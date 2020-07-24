From: "flavorjones" <flavorjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Fri, 24 Jul 2020 18:12:53 +0000
Message-ID: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784
X-GitHub-Login: flavorjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Describe the bug

For "system" configuration on Darwin, git looks for `$out/etc/gitconfig`; but on all other platforms git looks for `/etc/gitconfig`.

[This `makeFlags` setting]( https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/git-and-tools/git/default.nix#L98) introduces the inconsistency:
``` nix
  makeFlags = [
    ...
  ]
  ...
  ++ (if stdenv.isDarwin then ["NO_APPLE_COMMON_CRYPTO=1"] else ["sysconfdir=/etc"])
  ...
```
I'm prepared to submit a PR to make this behavior consistent, but would like the maintainers to validate the expected behavior (below).

#### To Reproduce

To see the differences in behavior between the two platforms, run
`/nix/store/path/to/git config -l --show-origin --system`.

On Darwin/OSX:
```
% /nix/store/9ppnh5piba9f2y939v32m8255fzxyn4c-git-2.26.2/bin/git config -l --show-origin --system
file:/nix/store/9ppnh5piba9f2y939v32m8255fzxyn4c-git-2.26.2/etc/gitconfig       credential.helper=osxkeychain
```
On Linux:
```
$ /nix/store/pj43dfd5k4zb0ivafkyqpr1blzd616ry-git-2.27.0/bin/git config -l --show-origin --system
fatal: unable to read config file '/etc/gitconfig': No such file or directory
```
Hopefully this demonstrates that the executable on Linux looks for `/etc/gitconfig` whereas the Darwin executable looks for a package-local `${out}/etc/gitconfig`.

#### Expected behavior

Git's "system" configuration lookup should behave consistently across platforms.

My opinion, **which I'd like the maintainers to validate or invalidate**, is that git's "system" configuration should be owned by the derivation; and so git on all platforms should look in `${prefix}/etc` (meaning `$out/etc` in a nix context) for the "sytem" configuration -- and anything in `/etc/gitconfig` would be ignored.

Reserving git's "system" configuration to be owned by the derivation is the least-surprising behavior, IMHO, and would also make the derivation open for modification (using a package-local `$out/etc/gitconfig` file) in downstream derivations (similar to what `nixpkgs.git` provides with `osxkeychain` configuration).

For example: I want to create an overlay of `git` named `gitWithStoreAuth` that will point git's credential helper at a specific credential store. This *should* be as easy as writing to a package-local `$out/etc/gitconfig`, however with the current implementation I would _also_ need to patch the `makeFlags` attribute to restore the expected, upstream-default behavior:
``` nix
    gitWithStoreAuth = super.git.overrideAttrs (attrs: {
      postInstall = attrs.postInstall + ''
        cat <<EOF > $out/etc/gitconfig
        [credential]
          helper = store --file /path/to/my/private/git_credential_store
        EOF
      '';

      # Override the superpackage "sysconfdir=/etc" makeflag by setting it a second time
      # so that git will read our config file.
      # This feels like an unnecessary additional step.
      makeFlags = attrs.makeFlags
                  ++ (super.stdenv.lib.optional super.stdenv.isLinux "sysconfdir=\${out}/etc");

    }
```
This feels like an unnecessary additional step.

Finally, I want to note that the **failure modes** from the current `sysconfdir` setting can be fairly mysterious. For example, another derivation might fail to build while retrieving dependencies from a private git repository, probably with an "authentication failure" error. That kind of an error can be challenging to trace back to this makeflag.

A possible implementation of this desired behavior would be:
``` diff
diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 5686b1c..1820fe5 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation {
   ++ (if perlSupport then ["PERL_PATH=${perlPackages.perl}/bin/perl"] else ["NO_PERL=1"])
   ++ (if pythonSupport then ["PYTHON_PATH=${python3}/bin/python"] else ["NO_PYTHON=1"])
   ++ stdenv.lib.optionals stdenv.isSunOS ["INSTALL=install" "NO_INET_NTOP=" "NO_INET_PTON="]
-  ++ (if stdenv.isDarwin then ["NO_APPLE_COMMON_CRYPTO=1"] else ["sysconfdir=/etc"])
+  ++ stdenv.lib.optional stdenv.isDarwin "NO_APPLE_COMMON_CRYPTO=1"
   ++ stdenv.lib.optionals stdenv.hostPlatform.isMusl ["NO_SYS_POLL_H=1" "NO_GETTEXT=YesPlease"]
   ++ stdenv.lib.optional withpcre2 "USE_LIBPCRE2=1"
   # git-gui refuses to start with the version of tk distributed with
```
**This could potentially be a breaking change**, though -- there may be folks and packages running on non-Darwin platforms that are using `/etc/gitconfig` to set behavior. Unfortunately, I can't find a way to compile or configure git to look for a system config file in both places (and I'm not sure that would be appropriate given Nix's design principles); but obviously users have global, local, and worktree hooks to inject additional configuration if they need to work around it.

**If the maintainers have other ideas on what expected behavior should be, please let me know.**

#### Additional context

For posterity, I'll provide a brief history of the use of the `sysconfdir` makeflag in this derivation.

In 2013, the flag was introduced in commit ae7adcb, when `/etc` was (apparently? ¯\\\_(ツ)\_/¯) commonly being used by nix packages for global configs:
``` diff
commit ae7adcb
Author: Domen Kožar <domen@dev.si>
Date:   Mon Jul 29 23:40:54 2013 +0200

    git: find global configs in /etc/ instead of /etc

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index fcd3b77..dd603e7 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   # required to support pthread_cancel()
   NIX_LDFLAGS = stdenv.lib.optionalString (!stdenv.isDarwin) "-lgcc_s";
 
-  makeFlags = "prefix=\${out} PERL_PATH=${perl}/bin/perl SHELL_PATH=${stdenv.shell} "
+  makeFlags = "prefix=\${out} sysconfdir=/etc/ PERL_PATH=${perl}/bin/perl SHELL_PATH=${stdenv.shell} "
       + (if pythonSupport then "PYTHON_PATH=${python}/bin/python" else "NO_PYTHON=1");
 
   # FIXME: "make check" requires Sparse; the Makefile must be tweaked
```
In 2015, to make sure a sandbox build could access this file, `/etc` was explicitly allowed in the sandbox profile by commit df80090:
``` diff
commit df80090
Author: Jude Taylor <me@jude.bio>
Date:   Thu Nov 12 18:59:17 2015 -0800

    use per-derivation sandbox profiles

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 0f07931..57ebb73 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation {
   # required to support pthread_cancel()
   NIX_LDFLAGS = stdenv.lib.optionalString (!stdenv.isDarwin) "-lgcc_s";
 
+  # without this, git fails when trying to check for /etc/gitconfig existence
+  __propagatedSandboxProfile = stdenv.lib.sandbox.allowDirectoryList "/etc";
+
   makeFlags = "prefix=\${out} sysconfdir=/etc/ PERL_PATH=${perl}/bin/perl SHELL_PATH=${stdenv.shell} "
       + (if pythonSupport then "PYTHON_PATH=${python}/bin/python" else "NO_PYTHON=1")
       + (if stdenv.isSunOS then " INSTALL=install NO_INET_NTOP= NO_INET_PTON=" else "")

```
In 2016, the `sysconfdir` makeflag was removed -- but only on Darwin! -- in 641a1e4 to allow usage of the `osxkeychain` credential helper:
``` diff
commit 641a1e4
Author: dipinhora <dipin@sendence.com>
Date:   Mon Oct 10 23:13:09 2016 -0400

    git: enable credential-osxkeychain for darwin

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index d80b48a..e432543 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
# ... <snip>
@@ -51,11 +54,17 @@ stdenv.mkDerivation {
   # without this, git fails when trying to check for /etc/gitconfig existence
   propagatedSandboxProfile = stdenv.lib.sandbox.allowDirectoryList "/etc";
 
-  makeFlags = "prefix=\${out} sysconfdir=/etc/ PERL_PATH=${perl}/bin/perl SHELL_PATH=${stdenv.shell} "
+  makeFlags = "prefix=\${out} PERL_PATH=${perl}/bin/perl SHELL_PATH=${stdenv.shell} "
       + (if pythonSupport then "PYTHON_PATH=${python}/bin/python" else "NO_PYTHON=1")
       + (if stdenv.isSunOS then " INSTALL=install NO_INET_NTOP= NO_INET_PTON=" else "")
-      + (if stdenv.isDarwin then " NO_APPLE_COMMON_CRYPTO=1" else "");
+      + (if stdenv.isDarwin then " NO_APPLE_COMMON_CRYPTO=1" else " sysconfdir=/etc/ ");
 
# ... <snip>
@@ -157,7 +171,15 @@ stdenv.mkDerivation {
        for prog in bin/gitk libexec/git-core/git-gui; do
          notSupported "$out/$prog"
        done
-     '');
+     '')
+   + stdenv.lib.optionalString stdenv.isDarwin ''
+    # enable git-credential-osxkeychain by default if darwin
+    cat > $out/etc/gitconfig << EOF
+[credential]
+   helper = osxkeychain
+EOF
+  '';
+
```
Finally, in 2017, with the advent of "modern nix", access to `/etc` from the sandbox profile was removed in commit 94fc721:
``` diff
commit 94fc721
Author: Dan Peebles <pumpkin@me.com>
Date:   Wed Nov 8 22:23:07 2017 -0500

    git: remove custom sandbox profile (not allowed by modern Nix anymore)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 6358a34..5e42992 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -53,9 +53,6 @@ stdenv.mkDerivation {
   NIX_LDFLAGS = stdenv.lib.optionalString (!stdenv.cc.isClang) "-lgcc_s"
               + stdenv.lib.optionalString (stdenv.isFreeBSD) "-lthr";
 
-  # without this, git fails when trying to check for /etc/gitconfig existence
-  propagatedSandboxProfile = stdenv.lib.sandbox.allowDirectoryList "/etc";
-
   makeFlags = "prefix=\${out} PERL_PATH=${perl}/bin/perl SHELL_PATH=${stdenv.shell} "
       + (if pythonSupport then "PYTHON_PATH=${python}/bin/python" else "NO_PYTHON=1")
       + (if stdenv.isSunOS then " INSTALL=install NO_INET_NTOP= NO_INET_PTON=" else "")
```
but at that point, the `sysconfdir` makeflag was still being passed in on linux, and hasn't been touched since.

#### Notify maintainers

@primeos @peti @wmertens @globin

#### Metadata

Linux:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-42-generic, Ubuntu, 16.04.6 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(&lt;redacted&gt;): `"nixpkgs-20.09pre235538.479dc4a80dc"`
 - nixpkgs: `/home/<redacted>/.nix-defexpr/channels/nixpkgs`

Darwin:
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(flavorjones): `"nixpkgs-20.09pre224406.5f14d99efed"`
 - nixpkgs: `/Users/flavorjones/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93784
