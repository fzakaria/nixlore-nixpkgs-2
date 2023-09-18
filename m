From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: Make ruleset.conf be rulesetFile to fix preCheckRuleset
Date: Mon, 18 Sep 2023 01:49:15 +0000
Message-ID: <230745.rc1328192840@nixpkgs.nixlore.dev>
In-Reply-To: <230745.patch.fb308b90f45d@nixpkgs.nixlore.dev>
References: <230745@nixpkgs.nixlore.dev> <230745.patch.fb308b90f45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230745#discussion_r1328192840
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -279,7 +279,7 @@ in
>              ''}
>            '';
>            checkPhase = lib.optionalString cfg.checkRuleset ''
> -            cp $out ruleset.conf
> +            cp ${if lib.isStorePath cfg.rulesetFile then cfg.rulesetFile else "$out"} ruleset.conf

I reviewed this PR again before merging it and found that changes should be made.

> When `rulesetFile` is set, `ruleset.conf` is just a file that includes that.

This is no longer true since https://github.com/NixOS/nixpkgs/pull/207758.

I think now we should `cp $out ruleset.conf`, copy rulesetFile and then make `include "${cfg.rulesetFile}"` in ruleset.conf point to our copied rulesetFile.
