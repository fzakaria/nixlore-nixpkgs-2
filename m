From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: create home directory for the pipewire user when running systemwide
Date: Mon, 06 Jun 2022 19:15:07 +0000
Message-ID: <176561.rc890465796@nixpkgs.nixlore.dev>
In-Reply-To: <176561.rc890324743@nixpkgs.nixlore.dev>
References: <176561@nixpkgs.nixlore.dev> <176561.rc890324743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176561#discussion_r890465796
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -251,6 +251,8 @@ in {
>          ] ++ lib.optional config.security.rtkit.enable "rtkit";
>          description = "Pipewire system service user";
>          isSystemUser = true;
> +        home = "/var/lib/pipewire";
> +        createHome = true;

I don't think so, though systemd _might_ by accident.
