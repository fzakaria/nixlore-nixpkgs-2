From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: generate and read yarn hash from dependencies dir
Date: Wed, 13 Sep 2023 21:57:52 +0000
Message-ID: <255009.rc1325118140@nixpkgs.nixlore.dev>
In-Reply-To: <255009.patch.3ffce56f46a4@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev> <255009.patch.3ffce56f46a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009#discussion_r1325118140
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -7,7 +7,8 @@
>  , pname ? "mastodon"
>  , version ? import ./version.nix
>  , srcOverride ? null
> -, dependenciesDir ? ./.  # Should contain gemset.nix, yarn.nix and package.json.
> +, dependenciesDir ? ./.  # Expected to contain gemset.nix
> +, yarnSha256 ? import ./yarn-sha256.nix

```suggestion
, yarnHash ? import ./yarn-hash.nix
```
