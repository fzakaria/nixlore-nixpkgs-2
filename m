From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 08:38:58 +0000
Message-ID: <241973.rc1320723510@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320723510
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -346,8 +490,8 @@ in {
>  
>              log_config = mkOption {
>                type = types.path;
> -              default = ./synapse-log_config.yaml;
> -              defaultText = lib.literalExpression "nixos/modules/services/matrix/synapse-log_config.yaml";
> +              default = genLogConfigFile "synapse";

would it make sense to set the default in the `config` block to give it normal priorities? Then it should be trivial to override the (relatively noisy) default loglevel like this:

```
services.matrix-synapse.settings.log_config.root.level = "WARN";
```

If we do this, we' d need to document the behavior though.
