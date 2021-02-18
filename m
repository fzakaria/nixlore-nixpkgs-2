From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 18 Feb 2021 10:18:25 +0000
Message-ID: <109561.rc578295239@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc577042416@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc577042416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r578295239
X-GitHub-Login: kragniz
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

I think anyone deploying this is going to be bringing their own certs anyway? I'd be keen to simplify
