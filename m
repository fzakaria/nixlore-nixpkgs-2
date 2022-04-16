From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] several gcc11 fixes
Date: Sat, 16 Apr 2022 20:00:27 +0000
Message-ID: <168877.rc851665810@nixpkgs.nixlore.dev>
In-Reply-To: <168877.patch.9028cd4effb3@nixpkgs.nixlore.dev>
References: <168877@nixpkgs.nixlore.dev> <168877.patch.9028cd4effb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168877#discussion_r851665810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cjdns/default.nix b/pkgs/tools/networking/cjdns/default.nix
> @@ -15,7 +15,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  CFLAGS = "-O2 -Wno-error=stringop-truncation";
> +  NIX_CFLAGS_COMPILE = [
> +    "-O2"
> +    "-Wno-error=array-bounds"
> +    "-Wno-error=stringop-overflow"
> +    "-Wno-error=stringop-overread"
> +    "-Wno-error=stringop-truncation"

This should be hardeningDisable
