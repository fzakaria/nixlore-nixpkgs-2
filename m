From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/rust: add cargoPurityFlag parameter
Date: Fri, 09 Dec 2022 09:05:07 +0000
Message-ID: <187838.rc1044230627@nixpkgs.nixlore.dev>
In-Reply-To: <187838.patch.d70a3f03ee62@nixpkgs.nixlore.dev>
References: <187838@nixpkgs.nixlore.dev> <187838.patch.d70a3f03ee62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838#discussion_r1044230627
X-GitHub-Login: SuperSandro2000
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

Not sure if we want to expose this or not. Could we easily inline this into build-rust-package?
