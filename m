From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torrenttools: init at 0.6.2
Date: Sun, 16 Oct 2022 15:22:30 +0000
Message-ID: <196070.rc996455652@nixpkgs.nixlore.dev>
In-Reply-To: <196070.r1143306132@nixpkgs.nixlore.dev>
References: <196070@nixpkgs.nixlore.dev> <196070.r1143306132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196070#discussion_r996455652
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsl-lite/default.nix b/pkgs/development/libraries/gsl-lite/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ninja ];
> +
> +  cmakeFlags = let toggleBool = x: if x then "ON" else "OFF"; in [
> +    "-DGSL_LITE_OPT_INSTALL_COMPAT_HEADER:BOOL=${toggleBool installCompatHeader}"
> +    "-DGSL_LITE_OPT_INSTALL_LEGACY_HEADERS:BOOL=${toggleBool installLegacyHeaders}"
> +  ];

This is a superficial nitpick, but this could be
```nix
lib.attrsets.mapAttrsToList
  (name: value: ''DGSL_LITE_OPT_${name}:BOOL=${if value then "ON" else "OFF"}'')
  { INSTALL_COMPAT_HEADER = installCompatHeader;
    NSTALL_LEGACY_HEADERS = installLegacyHeaders;
  }
```
