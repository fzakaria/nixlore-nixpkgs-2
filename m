From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Tue, 26 Jul 2022 23:20:13 +0000
Message-ID: <182382.rc930488642@nixpkgs.nixlore.dev>
In-Reply-To: <182382.patch.9f54821839aa@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.patch.9f54821839aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r930488642
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/portunus/default.nix b/pkgs/servers/portunus/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "sha256-CLjpiebQdEWuo5ae5KcBrzLs1hzZHiBIWOpaXdPIJAc=";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  postInstall = ''
> +    mv $out/bin/{,portunus-}orchestrator
> +    mv $out/bin/{,portunus-}server

Each of these `mv` seems to take care of two binaries. Are they identical so that one can be elided?
