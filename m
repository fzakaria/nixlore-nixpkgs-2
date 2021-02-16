From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Tue, 16 Feb 2021 18:25:41 +0000
Message-ID: <109561.rc577042416@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r577042416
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

Won't this overwrite the key after a reboot? Maybe instead we should only run this if the key does not exist

```
unitConfig.ConditionPathExists = "!${cfg.settings.global.private_key}";
```

In that case I would also remove `RemainAfterExit = true` so this check is performed each time dendrite starts.

What do you think?

Edit: And the same goes for other generated files, so maybe `ConditionPathExists` is not the best solution.
