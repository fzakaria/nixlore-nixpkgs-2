From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sokol: init at unstable-2022-06-13
Date: Thu, 16 Jun 2022 21:20:05 +0000
Message-ID: <177670.rc899531105@nixpkgs.nixlore.dev>
In-Reply-To: <177670.patch.d6b6545c9b2f@nixpkgs.nixlore.dev>
References: <177670@nixpkgs.nixlore.dev> <177670.patch.d6b6545c9b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177670#discussion_r899531105
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sokol/default.nix b/pkgs/development/libraries/sokol/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "sokol";
> +    rev = "3c7016105f3b7463f0cfc74df8a55642e5448c11";
> +    sha256 = "sha256-dKHb6GTp5aJPuWWXI4ZYnhgdXs23gGWyPymGPGwxcLY=";
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''

Whenever using custom `...Phase`s, decorate them with `runHook`s:

```suggestion
  installPhase = ''
    runHook preInstall

```
