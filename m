From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 19:28:04 +0000
Message-ID: <241973.rc1320849286@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320723510@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320723510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320849286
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

Hah, totally misread that, sorry :sweat_smile: 

ftr my point still stands, I think the current changes to log_config are still an improvement.

My preferred solution would be something like `services.matrix-synapse.logConfig.defaults` (and then perhaps the possibility to define custom settings per worker-name, i.e. `services.matrix-synapse.logConfig.federation-sender`, just a first idea though). I think that's preferable over special-casing the format renderer because this seems like too much of a deviation from how this rfc42 stuff works in other modules which might be rather unexpected.

However, I'm resolving this now. As I said, I consider this state an improvement over the previous stuff already and more sophisticated changes to logging in a PR about workers would be a clear case of feature creep IMHO. Feel free to file a follow-up PR with that if you want to, I'll add it to my todolist, perhaps I'll get to it soonish otherwise :)
