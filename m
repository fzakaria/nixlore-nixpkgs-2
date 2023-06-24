From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] installShellFiles: ensure shell completion has more than 256 bytes
Date: Sat, 24 Jun 2023 13:24:07 +0000
Message-ID: <239587.patch.743bac741806@nixpkgs.nixlore.dev>
In-Reply-To: <239587@nixpkgs.nixlore.dev>
References: <239587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239587/commits/743bac7418064dc5814ec21e5dd6c6c883d7d9ed
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an error in the completion script of tmuxp which were outputting
an error message instead of a proper script so a sanity check in the
installShellCompletion script is helpful to avoid this to happen in the
future.

After looking at possible ways to detect this, the only valid check I
found was based on the generated file size as any completion script I
could find had more than 256 bytes.

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 .../setup-hooks/install-shell-files.sh        | 19 +++++++-
 pkgs/test/install-shell-files/default.nix     | 48 ++++++++++---------
 2 files changed, 44 insertions(+), 23 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/install-shell-files.sh b/pkgs/build-support/setup-hooks/install-shell-files.sh
index 194b408b1050..2c5f00fc79bb 100644
--- a/pkgs/build-support/setup-hooks/install-shell-files.sh
+++ b/pkgs/build-support/setup-hooks/install-shell-files.sh
@@ -96,7 +96,7 @@ installManPage() {
 #
 # If any argument is `--` the remaining arguments will be treated as paths.
 installShellCompletion() {
-    local shell='' name='' cmdname='' retval=0 parseArgs=1 arg
+    local shell='' name='' cmdname='' size_check=256 retval=0 parseArgs=1 arg
     while { arg=$1; shift; }; do
         # Parse arguments
         if (( parseArgs )); then
@@ -122,6 +122,17 @@ installShellCompletion() {
                     return 1
                 }
                 continue;;
+            --size-check)
+                size_check=$1
+                shift || {
+                    echo 'installShellCompletion: error: --size-check flag expected an argument' >&2
+                    return 1
+                }
+                continue;;
+            --size-check=*)
+                # treat `--size-check=foo` the same as `--size-check foo`
+                size_check=${arg#--size-check=}
+                continue;;
             --cmd=*)
                 # treat `--cmd=foo` the same as `--cmd foo`
                 cmdname=${arg#--cmd=}
@@ -219,6 +230,12 @@ installShellCompletion() {
         else
             install -Dm644 -T "$arg" "$outPath"
         fi || return
+        # Sanity check file size to avoid assuming completion has succeed but it generate an invalid file.
+        local fileSize=$(stat -c%s "$outPath")
+        if (( fileSize < size_check )); then
+            echo "installShellCompletion: error: $outPath is too small ($fileSize only), use '--size-check $fileSize' to override" >&2
+            return 1
+        fi
         # Clear the per-path flags
         name=
     done
diff --git a/pkgs/test/install-shell-files/default.nix b/pkgs/test/install-shell-files/default.nix
index aef5acc1de6b..ecb9434e0727 100644
--- a/pkgs/test/install-shell-files/default.nix
+++ b/pkgs/test/install-shell-files/default.nix
@@ -49,11 +49,11 @@ recurseIntoAttrs {
   # installShellCompletion
 
   install-completion = runTest "install-completion" {} ''
-    echo foo > foo
-    echo bar > bar
-    echo baz > baz
-    echo qux > qux.zsh
-    echo quux > quux
+    dd bs=1 count=256 if=/dev/urandom of=foo
+    dd bs=1 count=256 if=/dev/urandom of=bar
+    dd bs=1 count=256 if=/dev/urandom of=baz
+    dd bs=1 count=256 if=/dev/urandom of=qux.zsh
+    dd bs=1 count=256 if=/dev/urandom of=quux
 
     installShellCompletion --bash foo bar --zsh baz qux.zsh --fish quux
 
@@ -66,7 +66,7 @@ recurseIntoAttrs {
   install-completion-output = runTest "install-completion-output" {
     outputs = [ "out" "bin" ];
   } ''
-    echo foo > foo
+    dd bs=1 count=256 if=/dev/urandom of=foo
 
     installShellCompletion --bash foo
 
@@ -78,9 +78,9 @@ recurseIntoAttrs {
     touch $out
   '';
   install-completion-name = runTest "install-completion-name" {} ''
-    echo foo > foo
-    echo bar > bar
-    echo baz > baz
+    dd bs=1 count=256 if=/dev/urandom of=foo
+    dd bs=1 count=256 if=/dev/urandom of=bar
+    dd bs=1 count=256 if=/dev/urandom of=baz
 
     installShellCompletion --bash --name foobar.bash foo --zsh --name _foobar bar --fish baz
 
@@ -89,9 +89,9 @@ recurseIntoAttrs {
     cmp baz $out/share/fish/vendor_completions.d/baz
   '';
   install-completion-inference = runTest "install-completion-inference" {} ''
-    echo foo > foo.bash
-    echo bar > bar.zsh
-    echo baz > baz.fish
+    dd bs=1 count=256 if=/dev/urandom of=foo.bash
+    dd bs=1 count=256 if=/dev/urandom of=bar.zsh
+    dd bs=1 count=256 if=/dev/urandom of=baz.fish
 
     installShellCompletion foo.bash bar.zsh baz.fish
 
@@ -100,10 +100,10 @@ recurseIntoAttrs {
     cmp baz.fish $out/share/fish/vendor_completions.d/baz.fish
   '';
   install-completion-cmd = runTest "install-completion-cmd" {} ''
-    echo foo > foo.bash
-    echo bar > bar.zsh
-    echo baz > baz.fish
-    echo qux > qux.fish
+    dd bs=1 count=256 if=/dev/urandom of=foo.bash
+    dd bs=1 count=256 if=/dev/urandom of=bar.zsh
+    dd bs=1 count=256 if=/dev/urandom of=baz.fish
+    dd bs=1 count=256 if=/dev/urandom of=qux.fish
 
     installShellCompletion --cmd foobar --bash foo.bash --zsh bar.zsh --fish baz.fish --name qux qux.fish
 
@@ -113,13 +113,17 @@ recurseIntoAttrs {
     cmp qux.fish $out/share/fish/vendor_completions.d/qux
   '';
   install-completion-fifo = runTest "install-completion-fifo" {} ''
+    dd bs=1 count=256 if=/dev/urandom of=foo.bash
+    dd bs=1 count=256 if=/dev/urandom of=bar.zsh
+    dd bs=1 count=256 if=/dev/urandom of=baz.fish
+
     installShellCompletion \
-      --bash --name foo.bash <(echo foo) \
-      --zsh --name _foo <(echo bar) \
-      --fish --name foo.fish <(echo baz)
+      --bash --name foo.bash <(cat foo.bash) \
+      --zsh --name _foo <(cat bar.zsh) \
+      --fish --name foo.fish <(cat baz.fish)
 
-    [[ $(<$out/share/bash-completion/completions/foo.bash) == foo ]] || { echo "foo.bash comparison failed"; exit 1; }
-    [[ $(<$out/share/zsh/site-functions/_foo) == bar ]] || { echo "_foo comparison failed"; exit 1; }
-    [[ $(<$out/share/fish/vendor_completions.d/foo.fish) == baz ]] || { echo "foo.fish comparison failed"; exit 1; }
+    cmp foo.bash $out/share/bash-completion/completions/foo.bash
+    cmp bar.zsh $out/share/zsh/site-functions/_foo
+    cmp baz.fish $out/share/fish/vendor_completions.d/foo.fish
   '';
 }
