From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ekam: init at 2021-09-18
Date: Sat, 16 Oct 2021 17:26:49 +0000
Message-ID: <141064.rc730290283@nixpkgs.nixlore.dev>
In-Reply-To: <141064.rc730285769@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev> <141064.rc730285769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064#discussion_r730290283
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ekam/default.nix b/pkgs/development/tools/build-managers/ekam/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # of the nix store -- but ekam builds capnp locally and links against it,
> +  # so that causes the build to fail. So, we turn this off.
> +  #
> +  # See: https://nixos.wiki/wiki/Development_environment_with_nix-shell#Troubleshooting
> +  buildPhase = ''
> +    unset NIX_ENFORCE_PURITY
> +    make PARALLEL=$NIX_BUILD_CORES
> +  '';

So `unset NIX_ENFORCE_PURITY` should be moved to `preBuild`?

But `make PARALLEL=$NIX_BUILD_CORES` still needs to be specified in the `buildPhase`, as otherwise the portion of the build after the ekam bootstrap [will use](https://github.com/capnproto/ekam/blob/77c338f8bd8f4a2ce1e6199b2a52363f1fccf388/Makefile#L24) `$(shell nproc)` cores, the default:
