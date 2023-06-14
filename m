From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugs: init at 2.0.17
Date: Wed, 14 Jun 2023 08:08:59 +0000
Message-ID: <237608.rc1229194726@nixpkgs.nixlore.dev>
In-Reply-To: <237608.rc1229172423@nixpkgs.nixlore.dev>
References: <237608@nixpkgs.nixlore.dev> <237608.rc1229172423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237608#discussion_r1229194726
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ugs/default.nix b/pkgs/tools/misc/ugs/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    exec = "ugs";
> +    comment = "A cross-platform G-Code sender for GRBL, Smoothieware, TinyG and G2core.";
> +    desktopName = "Universal-G-Code-Sender";
> +    categories = [ "Game" ];
> +  };
> +
> +in
> +stdenv.mkDerivation rec {

I think this specific case is a case where `finalAttrs` is not necessary, since it's only used to set the version number, which when overridden via overrideAttrs will always be changed by the user. So in this case, `finalAttrs` does not add anything, so I won't implement it.
