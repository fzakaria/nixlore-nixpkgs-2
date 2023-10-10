From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Tue, 10 Oct 2023 16:00:49 +0000
Message-ID: <255547.rc1352839547@nixpkgs.nixlore.dev>
In-Reply-To: <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1352839547
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -470,90 +578,116 @@ let
>        setLoginUid = mkDefault cfg.startSession;
>        limits = mkDefault config.security.pam.loginLimits;
>  
> +      text = let
> +        ensureUniqueOrder = type: rules:
> +          let
> +            headRules = if rules == [] then [] else [ (head rules) ];
> +            tailRules = if rules == [] then [] else tail rules;

```suggestion
            headRules = take 1 rules;
            tailRules = drop 1 rules;
```
