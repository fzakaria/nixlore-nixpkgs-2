From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: add version tests
Date: Mon, 18 Sep 2023 17:16:16 +0000
Message-ID: <255781.rc1329055141@nixpkgs.nixlore.dev>
In-Reply-To: <255781.patch.82fc5f41b350@nixpkgs.nixlore.dev>
References: <255781@nixpkgs.nixlore.dev> <255781.patch.82fc5f41b350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255781#discussion_r1329055141
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sketchybar/default.nix b/pkgs/os-specific/darwin/sketchybar/default.nix
> @@ -53,6 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = sketchybar;

When finalAttrs is available then `package = finalAttrs.finalPackage;`
