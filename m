From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Thu, 06 Jul 2023 22:29:37 +0000
Message-ID: <241973.rc1254986271@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1254960174@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1254960174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1254986271
X-GitHub-Login: 999eagle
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

I haven't changed this part of the module, but I don't really see why we shouldn't chmod it to 0600?
