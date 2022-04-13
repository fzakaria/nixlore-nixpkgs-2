From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Implement and test hibernation
Date: Wed, 13 Apr 2022 20:09:52 +0000
Message-ID: <168477.rc849855892@nixpkgs.nixlore.dev>
In-Reply-To: <168477.rc849417090@nixpkgs.nixlore.dev>
References: <168477@nixpkgs.nixlore.dev> <168477.rc849417090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168477#discussion_r849855892
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
> @@ -29,6 +30,11 @@ let
>        "/".device = "/dev/vda2";
>      };
>      swapDevices = mkOverride 0 [ { device = "/dev/vda1"; } ];
> +    boot.resumeDevice = mkIf systemdStage1 "/dev/vda1";

How does this currently work? The docs are vague:

> If left empty, the swap partitions are used.

Which swap partition? At what offset? How does it choose?
