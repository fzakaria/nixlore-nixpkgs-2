From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Thu, 08 Apr 2021 19:16:23 +0000
Message-ID: <116578.rc610021860@nixpkgs.nixlore.dev>
In-Reply-To: <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r610021860
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,79 @@
> [...]
> +        Environment = [
> +          "HOME=${cfg.userDir}"
> +        ];
> +        ExecStart = "${cfg.package}/bin/node-red --settings ${cfg.configFile} --port ${toString cfg.port} --userDir ${cfg.userDir} ${concatStringsSep " " (mapAttrsToList (name: value: "-D ${name}=${value}") cfg.define)}";
> +        PrivateTmp = true;
> +        Restart = "always";
> +        StateDirectory = "node-red";
> +        WorkingDirectory = "${cfg.userDir}";

```suggestion
        WorkingDirectory = cfg.userDir;
```
