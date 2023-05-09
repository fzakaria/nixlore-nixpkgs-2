From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: Make ruleset.conf be rulesetFile to fix preCheckRuleset
Date: Tue, 09 May 2023 10:24:03 +0000
Message-ID: <230745.rc1188449215@nixpkgs.nixlore.dev>
In-Reply-To: <230745.rc1188099788@nixpkgs.nixlore.dev>
References: <230745@nixpkgs.nixlore.dev> <230745.rc1188099788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230745#discussion_r1188449215
X-GitHub-Login: yu-re-ka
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

I think it should, because it is `types.path` and not `types.str`. So it would be copied to the nix store at eval time.
