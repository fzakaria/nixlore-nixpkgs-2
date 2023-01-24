From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmate-sh: init at 1.0.2
Date: Tue, 24 Jan 2023 00:44:49 +0000
Message-ID: <211819.c1401214306@nixpkgs.nixlore.dev>
In-Reply-To: <211819@nixpkgs.nixlore.dev>
References: <211819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211819#issuecomment-1401214306
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I'm just trying to avoid misrepresentations and prefer to stop shy of telling you what to use or not.

The single biggest difference _for now_ is that resholve blocks the build when it can't find dependencies (or notices dynamic syntax that prevents it from assessing whether an external dependency is present) and makes you whitelist them if they're really supposed to come from the user's PATH at runtime.

patsh isn't (yet) ensuring that the script doesn't use external commands that aren't on the PATH. If the upstream adds a new external dependency it'll be up to you to know/notice; build failures won't keep the update bot or other contributors from rubber-stamping updates that don't cause a failure. (This probably isn't a big deal in your case; it doesn't seem like your upstream is very active.)

The output _looks_ fine in this case because all but one of the external commands used in rmate-sh come from coreutils, and coreutils just happens to be part of the standard build environment. patsh picks coreutils up from the PATH automatically and produces a result that smells ~fine. But it didn't tell you that `hostname` is also a dependency in the script (and it wouldn't have told you if you missed any other external dependencies that you didn't already know about.)

Unfortunately, shell is a gnarly language with a lot of bespoke dynamic practices out in the wild that just don't really square well with how Nix works, and the dynamic hostname detection routine at https://github.com/aurora/rmate/blob/5f8a56678eacee80388c9dbd10fe28e6f83196a4/rmate#L41-L55 qualifies.

The ~cleanest way to deal with this dynamic behavior is probably to just use makeWrapper to wrap the executable and inject a PATH that includes coreutils + hostname, but that likewise provides no protection against upstream introducing new dependencies.

`resholve` has levers that are able to ~fix this, but they're all a little awkward (in this specific case), so if it were my package, I would probably bother adding a patch or using `subsituteInPlace` to change `
hostname=$($(hostname_command))` to `
hostname=$(hostname)` and then let resholve handle the rest (or let patsh, if you are okay with the risk of new upstream dependencies).

Here's a commit showing what that would look like: https://github.com/abathur/nixpkgs/commit/fe49c28642443e411358c1b3ab8412a6bbee974a

And here's the diff between that and what patsh is currently giving you:
```diff
diff --git a/rmate-patsh-result/bin/rmate b/rmate-resholve-result/bin/rmate
index 2825e080bf3..0d8668e74a8 100755
--- a/rmate-patsh-result/bin/rmate
+++ b/rmate-resholve-result/bin/rmate
@@ -39,7 +39,7 @@ version_string="rmate-sh $version ($version_date)"
 
 # determine hostname
 function hostname_command(){
-    if command -v hostname >/dev/null 2>&1; then
+    if command -v /nix/store/m4i99396s69r4545id92flv62kbb53i5-hostname-shell_cmds-187/bin/hostname >/dev/null 2>&1; then
         echo "hostname"
     else {
         HOSTNAME_DESCRIPTOR="/proc/sys/kernel/hostname"
@@ -52,7 +52,7 @@ function hostname_command(){
     fi
 }
 
-hostname=$($(hostname_command))
+hostname=$(/nix/store/m4i99396s69r4545id92flv62kbb53i5-hostname-shell_cmds-187/bin/hostname)
 
 # default configuration
 host=localhost
@@ -430,3 +430,15 @@ if [[ $nowait = true ]]; then
 else
     handle_connection
 fi
+
+### resholve directives (auto-generated) ## format_version: 3
+# resholve: keep /nix/store/bwrmdh64v9b0ygl3bv3ys0x7fw4pykg5-coreutils-9.1/bin/basename
+# resholve: keep /nix/store/bwrmdh64v9b0ygl3bv3ys0x7fw4pykg5-coreutils-9.1/bin/cat
+# resholve: keep /nix/store/bwrmdh64v9b0ygl3bv3ys0x7fw4pykg5-coreutils-9.1/bin/dd
+# resholve: keep /nix/store/bwrmdh64v9b0ygl3bv3ys0x7fw4pykg5-coreutils-9.1/bin/dirname
+# resholve: keep /nix/store/bwrmdh64v9b0ygl3bv3ys0x7fw4pykg5-coreutils-9.1/bin/readlink
+# resholve: keep /nix/store/bwrmdh64v9b0ygl3bv3ys0x7fw4pykg5-coreutils-9.1/bin/rm
+# resholve: keep /nix/store/bwrmdh64v9b0ygl3bv3ys0x7fw4pykg5-coreutils-9.1/bin/touch
+# resholve: keep /nix/store/bwrmdh64v9b0ygl3bv3ys0x7fw4pykg5-coreutils-9.1/bin/wc
+# resholve: keep /nix/store/m4i99396s69r4545id92flv62kbb53i5-hostname-shell_cmds-187/bin/hostname
```
