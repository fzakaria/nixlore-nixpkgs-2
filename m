From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipaexfont: use mkDerivation
Date: Tue, 04 Oct 2022 13:38:35 +0000
Message-ID: <193933.rc986879006@nixpkgs.nixlore.dev>
In-Reply-To: <193933.patch.2dbf371a4577@nixpkgs.nixlore.dev>
References: <193933@nixpkgs.nixlore.dev> <193933.patch.2dbf371a4577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193933#discussion_r986879006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ipaexfont/default.nix b/pkgs/data/fonts/ipaexfont/default.nix
> @@ -1,16 +1,27 @@
> [...]
> -    mkdir -p $out/share/fonts
> -    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/opentype
> +    runHook postInstall
>    '';
>  
> -  sha256 = "0wp369kri33kb1mmiq4lpl9i4xnacw9fj63ycmkmlkq64s8qnjnx";
> +  outputHashMode = "recursive";
> +  outputHash = "sha256-11NYDZ3umJqU+oqkfJgrmNHb5nJmOM0ShuAmhCZ+fb4=";

Why do we need to double hash this?
