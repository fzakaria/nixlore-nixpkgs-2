From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: convert simple settings to freeform settings
Date: Wed, 22 Jun 2022 19:59:35 +0000
Message-ID: <173669.rc904176540@nixpkgs.nixlore.dev>
In-Reply-To: <173669.rc877963032@nixpkgs.nixlore.dev>
References: <173669@nixpkgs.nixlore.dev> <173669.rc877963032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173669#discussion_r904176540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -386,11 +386,11 @@ in
> [...]
> -          DISABLE_SSH = false;
> -          SSH_PORT = cfg.ssh.clonePort;
> +          DISABLE_SSH = lib.mkDefault false;
> +          SSH_PORT = lib.mkDefault cfg.ssh.clonePort;
>          })
>          (mkIf (!cfg.ssh.enable) {
> -          DISABLE_SSH = true;
> +          DISABLE_SSH = lib.mkDefault true;

Pushed a first freeform settings change.
