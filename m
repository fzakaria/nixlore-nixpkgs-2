From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password: init
Date: Tue, 29 Mar 2022 21:25:51 +0000
Message-ID: <165806.rc837924136@nixpkgs.nixlore.dev>
In-Reply-To: <165806.patch.d1ac88811f02@nixpkgs.nixlore.dev>
References: <165806@nixpkgs.nixlore.dev> <165806.patch.d1ac88811f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165806#discussion_r837924136
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password.nix b/nixos/modules/programs/_1password.nix
> @@ -0,0 +1,46 @@
> [...]
> +        description = ''
> +          The 1Password CLI derivation to use.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {

I haven't tested this, but something like this should work to ensure that people don't try and use and old version of `1password-cli` that won't work.

```suggestion
  config = mkIf cfg.enable {
    assertions = [ 
      { 
        assertion = lib.versionOlder cfg.package.version "2.0.0";
        message = "1password-cli version 2.0.0 or greater is required (version ${cfg.package.version} provided)";
      }
    ];
      
```
