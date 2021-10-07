From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bareos: 17.2.7 -> 20.0.3
Date: Thu, 07 Oct 2021 21:38:58 +0000
Message-ID: <140834.rc724552270@nixpkgs.nixlore.dev>
In-Reply-To: <140834.rc724494035@nixpkgs.nixlore.dev>
References: <140834@nixpkgs.nixlore.dev> <140834.rc724494035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140834#discussion_r724552270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bareos/default.nix b/pkgs/tools/backup/bareos/default.nix
> @@ -1,82 +1,106 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, pkg-config
> +, rpcsvc-proto
> +, libtirpc
> +, gtest
> +, gmock ? null # not available on darwin

> So, it looks like that CI check is trying to eval this derivation on darwin, even though meta.platforms doesn't list darwin.

That doesn't matter for this error. Let me check whats going on here.

> Maybe the eval step is using a cached map of which packages are valid where?

No, the data is live.
