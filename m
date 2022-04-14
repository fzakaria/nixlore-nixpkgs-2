From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Implement and test hibernation
Date: Thu, 14 Apr 2022 13:47:27 +0000
Message-ID: <168477.rc850463345@nixpkgs.nixlore.dev>
In-Reply-To: <168477.rc849417090@nixpkgs.nixlore.dev>
References: <168477@nixpkgs.nixlore.dev> <168477.rc849417090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168477#discussion_r850463345
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
> @@ -29,6 +30,11 @@ let
>        "/".device = "/dev/vda2";
>      };
>      swapDevices = mkOverride 0 [ { device = "/dev/vda1"; } ];
> +    boot.resumeDevice = mkIf systemdStage1 "/dev/vda1";

I also think most users don't expect to have to specify their resume device, particularly if they only have one swap device anyway. So this is a UX regression for *most* people IMO.
