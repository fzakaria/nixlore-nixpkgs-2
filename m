From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: update to 1.21.0, rename from bitwarden_rs
Date: Tue, 08 Jun 2021 23:59:13 +0000
Message-ID: <126187.rc647872403@nixpkgs.nixlore.dev>
In-Reply-To: <126187.patch.dc1b56c71409@nixpkgs.nixlore.dev>
References: <126187@nixpkgs.nixlore.dev> <126187.patch.dc1b56c71409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126187#discussion_r647872403
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -131,15 +135,15 @@ in {
> [...]
>      };
>  
> -    systemd.services.backup-bitwarden_rs = mkIf (cfg.backupDir != null) {
> -      description = "Backup bitwarden_rs";
> +    systemd.services.backup-vaultwarden = mkIf (cfg.backupDir != null) {
> +      description = "Backup vaultwarden";
>        environment = {
>          DATA_FOLDER = "/var/lib/bitwarden_rs";

You *could* make this conditional on `stateVersion`.
