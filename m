From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 18 Feb 2021 15:51:51 +0000
Message-ID: <109561.rc578532040@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc577042416@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc577042416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r578532040
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,209 @@
> [...]
> +          ExecStart = lib.strings.concatStringsSep " " ([
> +            "${pkgs.matrix-dendrite}/bin/generate-keys"
> +          ] ++ lib.optionals cfg.generatePrivateKey [
> +            "--private-key ${cfg.settings.global.private_key}"
> +          ] ++ lib.optionals cfg.generateTls [
> +            "--tls-cert ${cfg.tlsCert}"
> +            "--tls-key ${cfg.tlsKey}"
> +          ]);

Is it worth having the one-shot service for the private-key at that point?
