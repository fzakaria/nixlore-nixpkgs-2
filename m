From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: fix signing key path in fix-permissions script
Date: Tue, 21 Mar 2023 13:49:52 +0000
Message-ID: <222336.rc1143409414@nixpkgs.nixlore.dev>
In-Reply-To: <222336.rc1143383532@nixpkgs.nixlore.dev>
References: <222336@nixpkgs.nixlore.dev> <222336.rc1143383532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222336#discussion_r1143409414
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -755,8 +755,8 @@ in {
>          Group = "matrix-synapse";
>          WorkingDirectory = cfg.dataDir;
>          ExecStartPre = [ ("+" + (pkgs.writeShellScript "matrix-synapse-fix-permissions" ''
> -          chown matrix-synapse:matrix-synapse ${cfg.dataDir}/homeserver.signing.key
> -          chmod 0600 ${cfg.dataDir}/homeserver.signing.key
> +          chown matrix-synapse:matrix-synapse ${cfg.settings.signing_key_path}
> +          chmod 0600 ${cfg.settings.signing_key_path}

I don't feel strongly about disallowing write access to the signing key for the homeserver user itself. It probably is sufficient to make it read-only, once it does indeed exist.
