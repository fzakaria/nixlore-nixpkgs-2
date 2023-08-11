From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Fri, 11 Aug 2023 15:44:03 +0000
Message-ID: <247527.rc1291523339@nixpkgs.nixlore.dev>
In-Reply-To: <247527.rc1291507938@nixpkgs.nixlore.dev>
References: <247527@nixpkgs.nixlore.dev> <247527.rc1291507938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527#discussion_r1291523339
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -7,41 +7,34 @@
> [...]
> -      name = "${pname}-${version}";
> -      inherit pname version;
> -    }
> -  else
> -    { inherit name; }
> -) // {
> +fetchurl ({
> +  inherit name;

Yes, if `args` has `name` in it, then it will override it with `//` below, otherwise this `inhert` will set it to `"source"`.
