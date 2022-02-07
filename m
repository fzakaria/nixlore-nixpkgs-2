From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Mon, 07 Feb 2022 00:23:16 +0000
Message-ID: <155108.rc800255166@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.1d35ac84ee54@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.1d35ac84ee54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r800255166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/trilinos/default.nix b/pkgs/development/libraries/science/math/trilinos/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  pname = "trilinos";
> +  version = "12.12.1"; # Xyce 7.4 requires version 12.12.1
> +
> +  src = fetchurl {
> +    url = "https://github.com/trilinos/Trilinos/archive/refs/tags/${pname}-release-"
> +          + builtins.replaceStrings [ "." ] [ "-" ] version
> +          + ".tar.gz";

```suggestion
    url = "https://github.com/trilinos/Trilinos/archive/refs/tags/${pname}-release-${lib.replaceStrings [ "." ] [ "-" ] version}.tar.gz";
```
