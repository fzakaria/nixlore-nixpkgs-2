From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homepage-dashboard: init at 0.6.21
Date: Thu, 13 Jul 2023 08:23:36 +0000
Message-ID: <243094.rc1262201540@nixpkgs.nixlore.dev>
In-Reply-To: <243094.patch.b1cf2cb35928@nixpkgs.nixlore.dev>
References: <243094@nixpkgs.nixlore.dev> <243094.patch.b1cf2cb35928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243094#discussion_r1262201540
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  buildInputs = [
> +    nodePackages.node-gyp-build
> +  ];
> +
> +  env.PYTHON = "${python3}/bin/python";
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall
```
