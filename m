From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcetrail: fix darwin build
Date: Fri, 26 Feb 2021 16:34:24 +0000
Message-ID: <112795.rc583765265@nixpkgs.nixlore.dev>
In-Reply-To: <112795.rc583654188@nixpkgs.nixlore.dev>
References: <112795@nixpkgs.nixlore.dev> <112795.rc583654188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112795#discussion_r583765265
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -194,20 +252,24 @@ stdenv.mkDerivation rec {
> [...]
> +  doCheck = !stdenv.isDarwin && stdenv.isx86_64;
>  
>    meta = with lib; {
>      homepage = "https://www.sourcetrail.com";
>      description = "A cross-platform source explorer for C/C++ and Java";
>      platforms = platforms.all;
> -    license = licenses.gpl3;
> +    license = licenses.gpl3Plus;

I missed this, thanks for the tip. I'll include the change in the next update.
