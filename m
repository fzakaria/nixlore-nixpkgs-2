From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vassal: 3.3.2 -> 3.14.12
Date: Thu, 31 Dec 2020 17:21:57 +0000
Message-ID: <107897.rc550576146@nixpkgs.nixlore.dev>
In-Reply-To: <107897.rc550494928@nixpkgs.nixlore.dev>
References: <107897@nixpkgs.nixlore.dev> <107897.rc550494928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107897#discussion_r550576146
X-GitHub-Login: bennyandresen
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

I didn't see that it's using the prebuilt linux, so the above comment is not relevant.

However the `${pname}-linux.tar.bz2` should be `${name}-linux.tar.bz2`

Also the whole thing doesn't builds for me.
