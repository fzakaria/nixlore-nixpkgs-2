From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Sun, 07 Aug 2022 15:51:14 +0000
Message-ID: <182382.rc939687824@nixpkgs.nixlore.dev>
In-Reply-To: <182382.rc930488642@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.rc930488642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r939687824
X-GitHub-Login: majewsky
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

> Are they identical so that one can be elided?

No, Portunus explicitly has two separate binaries. One runs with root privileges, so that one is designed to pull as little libraries as possible.
