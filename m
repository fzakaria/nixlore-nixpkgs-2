From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "podman: remove wrapper"
Date: Sun, 26 Feb 2023 01:26:22 +0000
Message-ID: <216769.rc1118003113@nixpkgs.nixlore.dev>
In-Reply-To: <216769.rc1111310280@nixpkgs.nixlore.dev>
References: <216769@nixpkgs.nixlore.dev> <216769.rc1111310280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216769#discussion_r1118003113
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -9,8 +9,7 @@ let
>      extraPackages = cfg.extraPackages
>        # setuid shadow
>        ++ [ "/run/wrappers" ]
> -      # include pkgs.zfs by default in the wrapped podman used by the module so it is cached

As the tests are cached we can have a tests with and without zfs so both are cached. https://github.com/NixOS/nixpkgs/pull/218355
