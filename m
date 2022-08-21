From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] srb2, srb2kart: refactor
Date: Sun, 21 Aug 2022 03:16:19 +0000
Message-ID: <187320.rc950780062@nixpkgs.nixlore.dev>
In-Reply-To: <187320.patch.b8542bf7beb3@nixpkgs.nixlore.dev>
References: <187320@nixpkgs.nixlore.dev> <187320.patch.b8542bf7beb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187320#discussion_r950780062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
> @@ -47,39 +71,41 @@ in stdenv.mkDerivation rec {
> [...]
> -    mv $out/*.kart $out/share/games/SRB2Kart
> +    cp bin/srb2kart-${version} $out/bin/srb2kart
> +    wrapProgram $out/bin/srb2kart --set SRB2WADDIR "${assets}/share/srb2kart"
>    '';
>  
>    meta = with lib; {
> -    description = "SRB2Kart is a classic styled kart racer";
> +    inherit description;

```suggestion
    description = "SRB2Kart is a classic styled kart racer";
```
