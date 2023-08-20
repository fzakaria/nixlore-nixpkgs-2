From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Sun, 20 Aug 2023 11:39:49 +0000
Message-ID: <249243.rc1299362012@nixpkgs.nixlore.dev>
In-Reply-To: <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1299362012
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -459,7 +459,7 @@ let
>          else config;
>      in
>      if m ? config || m ? options then
> -      let badAttrs = removeAttrs m ["_class" "_file" "key" "disabledModules" "imports" "options" "config" "meta" "freeformType"]; in
> +      let badAttrs = removeAttrs m ["_class" "_file" "_loc" "key" "disabledModules" "imports" "options" "config" "meta" "freeformType"]; in

```suggestion
      let badAttrs = removeAttrs m ["_class" "_file" "key" "disabledModules" "imports" "options" "config" "meta" "freeformType"]; in
```

This shouldn't be necessary since it's only an internal attribute
