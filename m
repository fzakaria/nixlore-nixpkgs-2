From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint shells out to go
Date: Mon, 28 Nov 2022 02:28:40 +0000
Message-ID: <202592.c1328446601@nixpkgs.nixlore.dev>
In-Reply-To: <202592@nixpkgs.nixlore.dev>
References: <202592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202592#issuecomment-1328446601
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guess something like this might work?
```diff
diff --git a/pkgs/applications/networking/cluster/helm/chart-testing/default.nix b/pkgs/applications/networking/cluster/helm/chart-testing/default.nix
index 016eb40745b..376551882f9 100644
--- a/pkgs/applications/networking/cluster/helm/chart-testing/default.nix
+++ b/pkgs/applications/networking/cluster/helm/chart-testing/default.nix
@@ -48,14 +48,10 @@ buildGoModule rec {
       --zsh <($out/bin/ct completion zsh) \
       --fish <($out/bin/ct completion fish) \

-    wrapProgram $out/bin/ct --prefix PATH : ${lib.makeBinPath [
-      coreutils
-      git
-      kubectl
-      kubernetes-helm
-      yamale
-      yamllint
-    ]}
+    wrapProgram $out/bin/ct \
+      --run "command -v helm >/dev/null || echo 'requires: helm' && exit 1" \
+      --run "command -v kubectl >/dev/null || echo 'requires: kubectl' && exit 1" \
+      --prefix PATH : ${lib.makeBinPath [ coreutils git yamale yamllint ]}
   '';

   meta = with lib; {

```
We could add something to `makeWrapper` if we want something nicer? e.g.
```
  wrapProgram $out/bin/ct \
    --needs helm kubectl \
    --prefix PATH : ${lib.makeBinPath [ coreutils git yamale yamllint ]}
```
