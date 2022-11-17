From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firefox: add more options
Date: Thu, 17 Nov 2022 21:08:18 +0000
Message-ID: <201033.rc1025734092@nixpkgs.nixlore.dev>
In-Reply-To: <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
References: <201033@nixpkgs.nixlore.dev> <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201033#discussion_r1025734092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -49,42 +51,106 @@ in {
> [...]
> -        { inherit (cfg) policies; };
> -      in mkIf (cfg.policies != {}) "${policiesJSON}";
> +    environment.etc =
> +      let
> +        policiesJSON =
> +          policyFormat.generate
> +            "firefox-policies.json"
> +            { inherit (cfg) policies; };

```suggestion
        policiesJSON = policyFormat.generate "firefox-policies.json" { inherit (cfg) policies; };
```
