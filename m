From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: Make ruleset.conf be rulesetFile to fix preCheckRuleset
Date: Tue, 09 May 2023 13:31:01 +0000
Message-ID: <230745.rc1188604811@nixpkgs.nixlore.dev>
In-Reply-To: <230745.rc1188099788@nixpkgs.nixlore.dev>
References: <230745@nixpkgs.nixlore.dev> <230745.rc1188099788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230745#discussion_r1188604811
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

~~Indeed yes it’s a `path` so is always copied to the store.~~ I’m running with this patch right now with `rulesetFile` to fix some `skuid` check failures in the sandbox.
