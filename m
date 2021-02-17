From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Wed, 17 Feb 2021 07:28:29 +0000
Message-ID: <109561.rc577379788@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc562225463@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc562225463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r577379788
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,179 @@
> [...]
> +          ] ++ lib.optionals (cfg.httpsPort != null) [
> +            "--https-bind-address :${builtins.toString cfg.httpsPort}"
> +          ] ++ lib.optionals (cfg.tls_cert != null) [
> +            "--tls-cert ${cfg.tls_cert}"
> +          ] ++ lib.optionals (cfg.tls_key != null) [
> +            "--tls-key ${cfg.tls_key}"
> +          ]);
> +          ExecReload = "${pkgs.util-linux}/bin/kill -HUP $MAINPID";

Yeah, I'm saying currently (without the full path) reload doesn't work for me.
