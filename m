From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.installApplication + unpkg + unxar: init
Date: Tue, 30 Nov 2021 19:57:23 +0000
Message-ID: <147567.rc759614702@nixpkgs.nixlore.dev>
In-Reply-To: <147567.patch.0a8c91ef3b4d@nixpkgs.nixlore.dev>
References: <147567@nixpkgs.nixlore.dev> <147567.patch.0a8c91ef3b4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147567#discussion_r759614702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/installApplication/default.nix b/pkgs/os-specific/darwin/installApplication/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  sourceRoot = ".";
> +  src = fetchurl {
> +    name = builtins.replaceStrings [ "%20" ] [ "-" ] (builtins.head (builtins.match ".*/([^/]+)" url));
> +    inherit url sha256;
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +

```suggestion
```

Please disable unwanted phases with ``dontBuild = true;``.
