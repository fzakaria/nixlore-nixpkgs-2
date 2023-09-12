From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minify: 2.12.8 -> 2.12.9
Date: Tue, 12 Sep 2023 12:02:10 +0000
Message-ID: <254715.rc1322933970@nixpkgs.nixlore.dev>
In-Reply-To: <254715.rc1322900769@nixpkgs.nixlore.dev>
References: <254715@nixpkgs.nixlore.dev> <254715.rc1322900769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254715#discussion_r1322933970
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/minify/default.nix b/pkgs/development/web/minify/default.nix
> @@ -46,5 +46,6 @@ buildGoModule rec {
>      changelog = "https://github.com/tdewolff/minify/releases/tag/v${version}";
>      license = licenses.mit;
>      maintainers = with maintainers; [ gaelreyrol ];
> +    mainProgram = "minify";

`lib.getExe` deprecated the behavior that assumes that the binary has the same name as the derivation. See #246386
