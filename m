From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Thu, 22 Jul 2021 17:14:55 +0000
Message-ID: <131118.rc675000252@nixpkgs.nixlore.dev>
In-Reply-To: <131118.patch.ea9d5876a05a@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev> <131118.patch.ea9d5876a05a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#discussion_r675000252
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -70,116 +70,132 @@ let
> [...]
> +    ];
> +
> +    systemd.services.sanoid = {
> +      description = "Sanoid snapshot service";
> +      serviceConfig = {
> +        ExecStartPre = map
> +          (dataset: lib.escapeShellArgs [
> +            "+/run/booted-system/sw/bin/zfs"

:+1: might be worth adding a comment here saying it is explicitly the booted system to maintain the stable API needed by ZFS.
