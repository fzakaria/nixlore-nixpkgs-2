From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getLicenseFromSpdxId function (resumed)
Date: Wed, 01 Dec 2021 17:45:51 +0000
Message-ID: <141856.rc760433277@nixpkgs.nixlore.dev>
In-Reply-To: <141856.patch.60950f739e0f@nixpkgs.nixlore.dev>
References: <141856@nixpkgs.nixlore.dev> <141856.patch.60950f739e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141856#discussion_r760433277
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -1,6 +1,7 @@
>  { pkgs ? import <nixpkgs> {}
>  , nodejs ? pkgs.nodejs
>  , yarn ? pkgs.yarn
> +, allowAliases ? (pkgs.config.allowAliases or false)

```suggestion
, allowAliases ? pkgs.config.allowAliases or true
```

We want it to be backwards compatible by default. Only CI sets it explicitly to `false`
