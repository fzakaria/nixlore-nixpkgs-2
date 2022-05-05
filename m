From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: add meta.mainProgram to many packages
Date: Thu, 05 May 2022 22:07:28 +0000
Message-ID: <171602.rc866349478@nixpkgs.nixlore.dev>
In-Reply-To: <171602@nixpkgs.nixlore.dev>
References: <171602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171602#discussion_r866349478
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/docker-credential-helpers/default.nix b/pkgs/tools/admin/docker-credential-helpers/default.nix
> @@ -45,5 +45,7 @@ buildGoPackage rec {
>      license = licenses.mit;
>      maintainers = [ maintainers.marsam ];
>      platforms = platforms.linux ++ platforms.darwin;
> +  } // lib.optionalAttrs stdenv.isDarwin {
> +    mainProgram = "docker-credential-osxkeychain";

Could you move this to a separate PR? I think having platform-dependent `mainProgram`s warrants some debate.
