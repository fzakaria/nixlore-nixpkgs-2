From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system/boot/systemd: add Ultrablue remote attestation in initrd
Date: Mon, 20 Mar 2023 10:09:02 +0000
Message-ID: <222068.rc1141887612@nixpkgs.nixlore.dev>
In-Reply-To: <222068.rc1141572642@nixpkgs.nixlore.dev>
References: <222068@nixpkgs.nixlore.dev> <222068.rc1141572642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222068#discussion_r1141887612
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/ultrablue.nix b/nixos/modules/system/boot/systemd/ultrablue.nix
> @@ -0,0 +1,39 @@
> [...]
> +    boot.initrd.systemd = {
> +      storePaths = [
> +        "${cfg.package}/bin/ultrablue-server"
> +        "${pkgs.toybox}/bin/sleep"
> +      ];
> +
> +      services.ultrablue-server = {
> +        after = [ "bluetooth.service" ];

We will need to check, yes.
