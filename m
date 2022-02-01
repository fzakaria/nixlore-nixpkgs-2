From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_=F0=9F=8F=A1_home-assistant:_spring_cleaning?=
Date: Tue, 01 Feb 2022 02:21:37 +0000
Message-ID: <157213.rc796222096@nixpkgs.nixlore.dev>
In-Reply-To: <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
References: <157213@nixpkgs.nixlore.dev> <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157213#discussion_r796222096
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -42,33 +35,72 @@ let
> [...]
> +    ++ map (component: component.dependencies or []) cfg.customComponents;
> +
> +  package = if (extraComponents != [] || extraPackages != [])
> +    then (cfg.package.override {
> +      inherit extraComponents;
> +      extraPackages = ps: with ps; cfg.extraPackages;
> +    })
>      else cfg.package;

Wondering if overriding unconditionally would hurt. The condition was previously

```
   package = if (cfg.autoExtraComponents && cfg.config != null)
```
