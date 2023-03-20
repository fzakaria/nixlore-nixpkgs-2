From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system/boot/systemd: add Ultrablue remote attestation in initrd
Date: Mon, 20 Mar 2023 03:05:40 +0000
Message-ID: <222068.rc1141578294@nixpkgs.nixlore.dev>
In-Reply-To: <222068.patch.232ddb33f5f5@nixpkgs.nixlore.dev>
References: <222068@nixpkgs.nixlore.dev> <222068.patch.232ddb33f5f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222068#discussion_r1141578294
X-GitHub-Login: ElvishJerricco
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

I know this is all copied from [the upstream file](https://github.com/ANSSI-FR/ultrablue/blob/dev/server/unit/ultrablue-server.service), but I'd like to avoid repeating the same mistakes.

1. `oneshot` doesn't seem right to me.
2. Can we order this after an appropriate unit rather than just sleeping for 5 seconds?
3. I can't imagine `StandardOutput = "tty"` is correct, is it?
