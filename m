From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: allow overriding yarnSha256
Date: Tue, 15 Nov 2022 10:30:30 +0000
Message-ID: <174202.rc1022616310@nixpkgs.nixlore.dev>
In-Reply-To: <174202.patch.a19c39c8ed16@nixpkgs.nixlore.dev>
References: <174202@nixpkgs.nixlore.dev> <174202.patch.a19c39c8ed16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174202#discussion_r1022616310
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -7,6 +7,7 @@
>  , version ? import ./version.nix
>  , srcOverride ? null
>  , dependenciesDir ? ./.  # Should contain gemset.nix, yarn.nix and package.json.
> +, yarnSha256 ? null

```suggestion
, yarnSha256Override ? null
```
? Because it is only needed when using `srcOverride`?
