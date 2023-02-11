From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgmatic: Allow defining multiple configurations
Date: Sat, 11 Feb 2023 18:02:32 +0000
Message-ID: <214759.rc1103672924@nixpkgs.nixlore.dev>
In-Reply-To: <214759.patch.919f2b2b6292@nixpkgs.nixlore.dev>
References: <214759@nixpkgs.nixlore.dev> <214759.patch.919f2b2b6292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214759#discussion_r1103672924
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
> @@ -5,54 +5,71 @@ with lib;
> [...]
> +      repositories = mkOption {
> +        type = listOf str;
> +        description = mdDoc ''
> +          Paths to local or remote repositories (required). Tildes are
> +          expanded. Multiple repositories are backed up to in
> +          sequence. Borg placeholders can be used. See the output of
> +          "borg help placeholders" for details. See ssh_command for
> +          SSH options like identity file or port. If systemd service

Can the systemd service *not* used?
