From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: init at 0.11.0
Date: Fri, 28 Aug 2020 23:35:00 +0000
Message-ID: <96569.rc479574432@nixpkgs.nixlore.dev>
In-Reply-To: <96569.patch.9ff28ce74325@nixpkgs.nixlore.dev>
References: <96569@nixpkgs.nixlore.dev> <96569.patch.9ff28ce74325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96569#discussion_r479574432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  inherit version src;
> +  goPackagePath = "go.senan.xyz/gonic";
> +  goDeps = ./deps.nix;
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ taglib alsaLib ];
> +
> +  patchPhase = lib.optionalString transcodingSupport ''

Overriding `patchPhase` breaks `patches` field. Use `postPatch` instead.
