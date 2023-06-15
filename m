From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.pkgsStatic.bash
Date: Thu, 15 Jun 2023 22:10:01 +0000
Message-ID: <210251.c1593787653@nixpkgs.nixlore.dev>
In-Reply-To: <210251@nixpkgs.nixlore.dev>
References: <210251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210251#issuecomment-1593787653
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 86535cad8f9..0c4f40511a0 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -204,8 +204,7 @@ let
       overlays = [ (self': super': {
         pkgsMusl = super';
       })] ++ overlays;
-      ${if stdenv.hostPlatform == stdenv.buildPlatform
-        then "localSystem" else "crossSystem"} = {
+       crossSystem = {
         parsed = makeMuslParsedPlatform stdenv.hostPlatform.parsed;
       };
     } else throw "Musl libc only supports 64-bit Linux systems.";
```

fixes the issue but could cause other issues , this is the commit that added it https://github.com/nixos/nixpkgs/commit/01dfe3f56019b0c330bc2e46da90146698844330

the linked issue has been removed by github because they removed all the PRs and issues made by volth... so i cannot confirm if it causes reintroduces issues
