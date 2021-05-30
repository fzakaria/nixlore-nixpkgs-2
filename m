From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] skytemple: init at 1.2.3
Date: Sun, 30 May 2021 23:57:42 +0000
Message-ID: <124977.rc642146899@nixpkgs.nixlore.dev>
In-Reply-To: <124977.rc642103758@nixpkgs.nixlore.dev>
References: <124977@nixpkgs.nixlore.dev> <124977.rc642103758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124977#discussion_r642146899
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tilequant/default.nix b/pkgs/development/python-modules/tilequant/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SkyTemple";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "189af203iay3inj1bbgm3hh1fshn879bcm28ypbvfp27fy7j5b25";
> +  };
> +
> +  patchPhase = "cp -R --no-preserve=mode ${aikku93-tilequant} __aikku93_tilequant";

I think he meant `postPatch`
Instead of overriding a phase directly it's more common to include customization in a post hook
