From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vassal: 3.3.2 -> 3.14.12
Date: Fri, 01 Jan 2021 18:17:59 +0000
Message-ID: <107897.rc550792414@nixpkgs.nixlore.dev>
In-Reply-To: <107897.rc550494928@nixpkgs.nixlore.dev>
References: <107897@nixpkgs.nixlore.dev> <107897.rc550494928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107897#discussion_r550792414
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vassal/default.nix b/pkgs/games/vassal/default.nix
> @@ -1,19 +1,21 @@
> [...]
> +  version = "3.4.12";
> +  name = "${pname}-${version}";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/vassalengine/${name}-linux.tar.bz2";
> -    sha256 = "1abhlkl27gyfa1lghvv76xa6ks5hiwv2s9wb9ddadm0m07f87n1w";
> +  src = fetchzip {
> +    url = "https://github.com/vassalengine/vassal/releases/download/${version}/${pname}-linux.tar.bz2";

Uh, sorry. This worked for me because I had the source already in the store and the sha didn't change when I rewrote the URL to use variables.

I have deleted the source and the package from the store and rebuilt, now seems to work.
