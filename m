From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "podman: remove wrapper"
Date: Sun, 19 Feb 2023 19:50:16 +0000
Message-ID: <216769.rc1111310280@nixpkgs.nixlore.dev>
In-Reply-To: <216769.patch.26e8392b9cd9@nixpkgs.nixlore.dev>
References: <216769@nixpkgs.nixlore.dev> <216769.patch.26e8392b9cd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216769#discussion_r1111310280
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

IIRC this should not be cached. Also this adds unnecessarily zfs to every system that uses podman which adds 90MB closure.
