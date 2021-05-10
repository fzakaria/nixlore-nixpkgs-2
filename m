From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Mon, 10 May 2021 04:14:49 +0000
Message-ID: <122374.rc629038124@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629038124
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,93 @@
> [...]
> +, version
> +, src
> +, setupHook ? null
> +, buildInputs ? []
> +, beamDeps ? []
> +, postPatch ? ""
> +, compilePorts ? false
> +, installPhase ? null

maybe we just remove this arguments and just
```
configurePhase = attrs.configurePhase or ''...'';
```
see mix-release.
Let me know if you want me to clarify further
