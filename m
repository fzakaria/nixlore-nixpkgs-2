From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: Make ruleset.conf be rulesetFile to fix preCheckRuleset
Date: Tue, 11 Jul 2023 22:35:23 +0000
Message-ID: <230745.rc1260350804@nixpkgs.nixlore.dev>
In-Reply-To: <230745.rc1188099788@nixpkgs.nixlore.dev>
References: <230745@nixpkgs.nixlore.dev> <230745.rc1188099788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230745#discussion_r1260350804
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

Apologies for the lengthy delay, been quite busy. I’ve:

- Altered to use `lib.isStorePath` to fix ①
- Altered to use `if` instead to fix ②…sorry the `or` was a silly mistake from juggling too many langs
- Rebased off latest master
- Tested each of these scenarios pass the checkPhase:
  - `rulesetFile = "/foo/bar"; preCheckRuleset = "sed -Ei '/include "\/foo\/bar"/d' ruleset.conf";`
  - `rulesetFile = pkgs.writeText "foo" "";`
  - `rulesetFile = null`
