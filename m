From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] programs.chromium fix policies for brave
Date: Tue, 06 Jul 2021 15:14:11 +0000
Message-ID: <129304.rc664648857@nixpkgs.nixlore.dev>
In-Reply-To: <129304.patch.98aa1c7e30c0@nixpkgs.nixlore.dev>
References: <129304@nixpkgs.nixlore.dev> <129304.patch.98aa1c7e30c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129304#discussion_r664648857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -100,5 +100,9 @@ in
>      # for google-chrome https://www.chromium.org/administrators/linux-quick-start
>      environment.etc."opt/chrome/policies/managed/default.json".text = builtins.toJSON defaultProfile;
>      environment.etc."opt/chrome/policies/managed/extra.json".text = builtins.toJSON cfg.extraOpts;
> +    # for brave
> +    environment.etc."brave/policies/managed/default.json".text = builtins.toJSON defaultProfile;
> +    environment.etc."brave/policies/managed/extra.json".text = builtins.toJSON cfg.extraOpts;
> +
>    };

```suggestion
    environment.etc."brave/policies/managed/extra.json".text = builtins.toJSON cfg.extraOpts;
  };
```
