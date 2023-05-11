From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: Make ruleset.conf be rulesetFile to fix preCheckRuleset
Date: Thu, 11 May 2023 02:34:49 +0000
Message-ID: <230745.rc1190576974@nixpkgs.nixlore.dev>
In-Reply-To: <230745.rc1188099788@nixpkgs.nixlore.dev>
References: <230745@nixpkgs.nixlore.dev> <230745.rc1188099788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230745#discussion_r1190576974
X-GitHub-Login: jian-lin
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

Two problems of the current implementation:
1. `checkPhase` will fail when `cfg.rulesetFile` is not in the nix store and we can not use `cfg.preCheckRuleset` to workaround that.
2. The value of `${cfg.rulesetFile or "$out"}` is always `cfg.rulesetFile`.
