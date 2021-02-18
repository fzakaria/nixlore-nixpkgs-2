From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 18 Feb 2021 08:23:06 +0000
Message-ID: <109561.rc578216316@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc577042416@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc577042416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r578216316
X-GitHub-Login: szlend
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

Maybe turn it into a shell script that generates each of those files separately when missing. Or you could just simplify the whole thing and remove TLS generation which I think was discussed previously in the PR. Self-signed certs are not very useful anyway and most people will use LetsEncrypt. In that case the `ConditionPathExists` trick would work.
