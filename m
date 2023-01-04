From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lab completion in zsh broken
Date: Wed, 04 Jan 2023 23:38:32 +0000
Message-ID: <209115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209115
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In a zsh shell:
```zsh
$ lab <TAB> xargs: .lab-wrapped: No such file or directory
```
This patch
```
diff --git a/pkgs/applications/version-management/lab/default.nix b/pkgs/applications/version-management/lab/default.nix
index 754fa778fed..f9760e77ac1 100644
--- a/pkgs/applications/version-management/lab/default.nix
+++ b/pkgs/applications/version-management/lab/default.nix
@@ -26,10 +26,12 @@ buildGoModule rec {
     wrapProgram $out/bin/lab \
       --prefix PATH ":" "${lib.makeBinPath [ git ]}" \
       --suffix PATH ":" "${lib.makeBinPath [ xdg-utils ]}"
+    $out/bin/lab completion zsh > tmp
+    sed -i s,.lab-wrapped,lab, tmp
     installShellCompletion --cmd lab \
       --bash <($out/bin/lab completion bash) \
       --fish <($out/bin/lab completion fish) \
-      --zsh <($out/bin/lab completion zsh)
+      --zsh <(cat tmp)
   '';
 
   meta = with lib; {
```
fixes it
```
$ lab <TAB>

ci         -- Work with GitLab CI pipelines and jobs
clone      -- GitLab aware clone repo command
completion -- Generates autocompletion for different shell implementations
fork       -- Fork a remote repository on GitLab and add as remote
help       -- Show the help for lab
i          -- Describe, list, and create issues
issue      -- Describe, list, and create issues
label      -- List and search labels
milestone  -- List and search milestones
mr         -- Describe, list, and create merge requests
project    -- Perform project level operations on GitLab
repo       -- Perform project level operations on GitLab
snip       -- Create a personal or project snippet
snippet    -- Create a personal or project snippet
todo       -- Check out the todo list for MR or issues
```
(this is on unstable)

Pinging maintainers @SuperSandro2000 @marsam

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209115
