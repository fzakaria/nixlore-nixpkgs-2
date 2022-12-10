From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/rust: add cargoPurityFlag parameter
Date: Sat, 10 Dec 2022 10:42:30 +0000
Message-ID: <187838.rc1045069347@nixpkgs.nixlore.dev>
In-Reply-To: <187838.rc1044230627@nixpkgs.nixlore.dev>
References: <187838@nixpkgs.nixlore.dev> <187838.rc1044230627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838#discussion_r1045069347
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -27,16 +27,29 @@ let
> [...]
> +  cargoBuildHook = cargoBuildHookFlexible { cargoPurityFlag = "--frozen"; };
> +
> +  # "Prevents Cargo from accessing the network for any reason.  Beware
> +  # that this may result in different dependency resolution than
> +  # online mode. Cargo will restrict itself to crates that are
> +  # downloaded locally, even if there might be a newer version as
> +  # indicated in the local copy of the index."
> +  cargoBuildHookOffline = cargoBuildHookFlexible { cargoPurityFlag = "--offline"; };

Ah, we can.

The problem was that `cargoBuildHook` is already exposed and didn't take an argument, so it has to continue to be usable that way.

For some reason I didn't notice that `cargoBuildHook` is a `callPackage` -- so I can add the argument there and give it a default argument that preserves the current behavior.

See ~~39b524943abde4080a7429ba9b0f93c2df39c5b9~~ d70a3f03ee62
