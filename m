From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Thu, 06 Jul 2023 22:00:28 +0000
Message-ID: <241973.rc1254960174@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1254960174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -719,66 +814,128 @@ in {
> [...]
> +                  --generate-keys
> +              '';
> +              serviceConfig = {
> +                ExecStartPre = [
> +                  ("+" + (pkgs.writeShellScript "matrix-synapse-fix-permissions" ''
> +                    chown matrix-synapse:matrix-synapse ${cfg.settings.signing_key_path}
> +                    chmod 0600 ${cfg.settings.signing_key_path}
> +                  ''))

Are we reducing the permissions? if so that is not super secure.
