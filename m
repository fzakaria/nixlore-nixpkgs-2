From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Wed, 27 Jul 2022 09:43:35 +0000
Message-ID: <182382.rc930851669@nixpkgs.nixlore.dev>
In-Reply-To: <182382.rc930488642@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.rc930488642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r930851669
X-GitHub-Login: SuperSandro2000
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

expanded this is

```
mv $out/bin/orchestrator $out/bin/portunus-orchestrator
mv $out/bin/server $out/bin/portunus-orchestrator
```

since I wrote this the makefile got updated and we could also use ``make build`` but that is usually not preferred for go packages.
