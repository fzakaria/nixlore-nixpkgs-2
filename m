From: "gurjeet" <gurjeet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build Guile bindings for GnuTLS package
Date: Sat, 20 Mar 2021 16:41:28 +0000
Message-ID: <117042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117042
X-GitHub-Login: gurjeet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am unable to build Guile bindings for GnuTLS package on macOS Catalina.

**To Reproduce**
Steps to reproduce the behavior:

1. Checkout the latest Nixpkgs repo
```
commit c2d3754b75586e2008c692fe9bc281f6a83b38a6 (HEAD -> gnutls_enable_guile_binding, origin/master, origin/HEAD)
Author: R. RyanTM <ryantm-bot@ryantm.com>
Date:   Wed Mar 10 06:14:01 2021 +0000

    xmlrpc_c: 1.51.06 -> 1.51.07
```
2. Apply the following patch to request building the Guile bindings as well.
```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3444df35798..908c03d0d0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14312,10 +14312,12 @@ in

   gnutls = callPackage ../development/libraries/gnutls/default.nix {
     inherit (darwin.apple_sdk.frameworks) Security;
     util-linux = util-linuxMinimal; # break the cyclic dependency
     autoconf = buildPackages.autoconf269;
+    guileBindings = true;
+    guile = guile_2_2;
   };

   gnutls-kdh = callPackage ../development/libraries/gnutls-kdh/3.5.nix {
     gperf = gperf_3_0;
   };
```
3. Build the GnuTLS package using the modified repo
```
nix-env -f ~/path/to/nixpkgs --keep-failed -iA gnutls
```
**Expected behavior**
I expected the build of the GnuTLS package to succeed. But it fails

**Additional context**

I'm using Nix on macOS/Darwin, so that may be a contributing factor.

In the same environment, if I change the patch to use guile_1_8, the build succeeds. But I'm interested in building the bindings using the latest(2.2) version of GnuTLS.

**Notify maintainers**

@edolstra @fpletz (maintainers of pkgs/development/libraries/gnutls/default.nix)
@bobrik , @jonringer, @lopsided98 (last 3 committers to above mentioned file)
@civodul (Since Ludo is all things Guile :-) Your perspective might help solve this faster)

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(gurjeet): `""`
 - channels(root): `"nixpkgs-21.05pre272788.870dbb751f4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117042
