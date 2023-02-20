From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "podman: remove wrapper"
Date: Mon, 20 Feb 2023 14:57:18 +0000
Message-ID: <216769.rc1112055996@nixpkgs.nixlore.dev>
In-Reply-To: <216769.rc1111310280@nixpkgs.nixlore.dev>
References: <216769@nixpkgs.nixlore.dev> <216769.rc1111310280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216769#discussion_r1112055996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -9,8 +9,7 @@ let
>      extraPackages = cfg.extraPackages
>        # setuid shadow
>        ++ [ "/run/wrappers" ]
> -      # include pkgs.zfs by default in the wrapped podman used by the module so it is cached

I don't think things get uploaded that where build when running the tests.

We don't need to make people pick that package, we just want it to be cached and then we can use it in the module.
