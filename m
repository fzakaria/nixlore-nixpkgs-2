From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyrsa: 3.0.8 -> 3.1.1
Date: Thu, 29 Dec 2022 21:07:54 +0000
Message-ID: <207911.rc1059149090@nixpkgs.nixlore.dev>
In-Reply-To: <207911.patch.aebbd7a48385@nixpkgs.nixlore.dev>
References: <207911@nixpkgs.nixlore.dev> <207911.patch.aebbd7a48385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207911#discussion_r1059149090
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/easyrsa/default.nix b/pkgs/tools/networking/easyrsa/default.nix
> @@ -1,33 +1,37 @@
> [...]
> +
>      substituteInPlace $out/bin/easyrsa \
> -      --subst-var out \
> -      --subst-var-by openssl ${openssl.bin}/bin/openssl
> +      --replace /usr/ $out/ \
> +      --replace '~VER~' '${version}' \
> +      --replace '~GITHEAD~' 'v${version}' \
> +      --replace '~DATE~' '1970-01-01'

I see this pattern a lot across nixpkgs and wonder if a utility function would be useful that turns the current nixpkgs version into a dummy date. 
(For example, 22.11 -> 2022-11-01).

Of course, the downside is that this forces a rebuild when nixpkgs changes, but the date is more "accurate".

May do this in a separate PR because it's come up in a handful of packages I maintain.
