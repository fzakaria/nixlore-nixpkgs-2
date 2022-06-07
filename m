From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: create home directory for the pipewire user when running systemwide
Date: Tue, 07 Jun 2022 21:38:11 +0000
Message-ID: <176561.rc891730929@nixpkgs.nixlore.dev>
In-Reply-To: <176561.rc890324743@nixpkgs.nixlore.dev>
References: <176561@nixpkgs.nixlore.dev> <176561.rc890324743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176561#discussion_r891730929
X-GitHub-Login: SuperSandro2000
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

Oh, you're right! Thanks for clarifying.
