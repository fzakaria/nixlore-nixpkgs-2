From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Sun, 04 Sep 2022 12:06:54 +0000
Message-ID: <188949.rc962302786@nixpkgs.nixlore.dev>
In-Reply-To: <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r962302786
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,212 @@
> [...]
> +            "${cfg.package}/bin/listmonk --config ${cfgFile} --idempotent --install --upgrade --yes"
> +            "${updateDatabaseConfigScript}/bin/update-database-config.sh"
> +          ];
> +          ExecStart = "${cfg.package}/bin/listmonk --config ${cfgFile}";
> +
> +          Restart = "on-failure";
> +
> +          StateDirectory = "listmonk";

```suggestion
          StateDirectory = [ "listmonk" "listmonk/uploads" ];
```

Avoid the above `mkdir` command i favour of `StateDirectory`.
