From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: Make ruleset.conf be rulesetFile to fix preCheckRuleset
Date: Tue, 09 May 2023 13:43:08 +0000
Message-ID: <230745.rc1188622539@nixpkgs.nixlore.dev>
In-Reply-To: <230745.rc1188099788@nixpkgs.nixlore.dev>
References: <230745@nixpkgs.nixlore.dev> <230745.rc1188099788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230745#discussion_r1188622539
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -142,7 +142,7 @@ in
>              '' else cfg.ruleset}
>            '';
>            checkPhase = lib.optionalString cfg.checkRuleset ''
> -            cp $out ruleset.conf
> +            cp ${cfg.rulesetFile or "$out"} ruleset.conf

Actually, I guess it’s not? E.g. `rulesetFile = "/etc/foo"` results in not being copied to the store and then the check fails with `cp: cannot stat '/etc/foo'`. So I guess yea, this only works if `rulesetFile` is a path in the store. Still, I think that’s fine since there’s likely no way to make the check usefully work when trying to reference a config that the build doesn’t know about at all.

FWIW, I use `rulesetFile` not to load a non-declarative ruleset, but to avoid having to `builtins.readFile` a the drv output that’s dynamically building the ruleset and so make another store path.
