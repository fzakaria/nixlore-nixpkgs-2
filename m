From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bareos: 17.2.7 -> 20.0.3
Date: Thu, 07 Oct 2021 20:51:27 +0000
Message-ID: <140834.rc724524609@nixpkgs.nixlore.dev>
In-Reply-To: <140834.rc724494035@nixpkgs.nixlore.dev>
References: <140834@nixpkgs.nixlore.dev> <140834.rc724494035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140834#discussion_r724524609
X-GitHub-Login: danderson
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

The eval failure:

```
checking Nixpkgs on aarch64-darwin
error: while evaluating 'callPackageWith' at /nix/store/zwycr9rym5yfw8ipsrgchl3gkigd32cb-source/lib/customisation.nix:117:35, called from /nix/store/zwycr9rym5yfw8ipsrgchl3gkigd32cb-source/pkgs/top-level/all-packages.nix:3600:12:
while evaluating 'makeOverridable' at /nix/store/zwycr9rym5yfw8ipsrgchl3gkigd32cb-source/lib/customisation.nix:67:24, called from /nix/store/zwycr9rym5yfw8ipsrgchl3gkigd32cb-source/lib/customisation.nix:121:8:
anonymous function at /nix/store/zwycr9rym5yfw8ipsrgchl3gkigd32cb-source/pkgs/tools/backup/bareos/default.nix:1:1 called without required argument 'gmock', at /nix/store/zwycr9rym5yfw8ipsrgchl3gkigd32cb-source/lib/customisation.nix:69:16
builder for '/nix/store/i071y4si4h5a562xk0rvd3r9g3fndi66-nixpkgs-release-checks.drv' failed with exit code 1
```

So, it looks like that CI check is trying to eval this derivation on darwin, even though meta.platforms doesn't list darwin.

One possible explanation: the previous version of this derivation _did_ ship for both linux and darwin. Maybe the eval step is using a cached map of which packages are valid where? I plan to try and re-add darwin support in a followup, but the changes were substantial enough that I wanted to make the broken->not-broken rewrite transition first.
