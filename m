From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system/boot/systemd: add Ultrablue remote attestation in initrd
Date: Mon, 20 Mar 2023 10:09:33 +0000
Message-ID: <222068.rc1141888178@nixpkgs.nixlore.dev>
In-Reply-To: <222068.rc1141578294@nixpkgs.nixlore.dev>
References: <222068@nixpkgs.nixlore.dev> <222068.rc1141578294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222068#discussion_r1141888178
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/ultrablue.nix b/nixos/modules/system/boot/systemd/ultrablue.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +        serviceConfig = {
> +          Type = "oneshot";
> +          # TODO: upstream hack, brrr
> +          ExecStartPre = "${pkgs.toybox}/bin/sleep 5";
> +          ExecStart = "${cfg.package}/bin/ultrablue-server";
> +          TimeoutSec = 60;
> +          StandardOutput = "tty";

It was already ordered after an appropriate unit, so the question is: what do we need to wait on? This is yet to be determined for me. :)
