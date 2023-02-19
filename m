From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "podman: remove wrapper"
Date: Sun, 19 Feb 2023 22:50:20 +0000
Message-ID: <216769.rc1111337211@nixpkgs.nixlore.dev>
In-Reply-To: <216769.rc1111310280@nixpkgs.nixlore.dev>
References: <216769@nixpkgs.nixlore.dev> <216769.rc1111310280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216769#discussion_r1111337211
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

Please suggest an alternative that will also be cached so we can avoid building from source if zfs is enabled.
