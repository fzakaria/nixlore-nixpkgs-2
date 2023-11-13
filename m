From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db-rest: init at 6.0.3
Date: Mon, 13 Nov 2023 18:40:35 +0000
Message-ID: <253655.rc1391524850@nixpkgs.nixlore.dev>
In-Reply-To: <253655.patch.a3625db6c40e@nixpkgs.nixlore.dev>
References: <253655@nixpkgs.nixlore.dev> <253655.patch.a3625db6c40e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253655#discussion_r1391524850
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/db-rest/default.nix b/pkgs/servers/db-rest/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, buildNpmPackage
> +, fetchFromGitHub
> +, nodejs_18
> +, nix-update-script
> +}:
> +let
> +  buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs_18; };
> +in buildNpmPackage' rec {

```suggestion
buildNpmPackage rec {
```

You can actually specify `nodejs` as an argument to `buildNpmPackage` now as of #265171, so move this to the `buildNpmPackage` args, please
