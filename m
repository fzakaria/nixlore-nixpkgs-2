From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Thu, 22 Apr 2021 19:46:06 +0000
Message-ID: <92814.rc618691940@nixpkgs.nixlore.dev>
In-Reply-To: <92814.patch.d55ff34bab8c@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev> <92814.patch.d55ff34bab8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#discussion_r618691940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/default.nix b/pkgs/build-support/dart/default.nix
> @@ -0,0 +1,165 @@
> [...]
> +, srcs ? null
> +, ... }@args:
> +
> +assert pubCacheDir == null -> pubSha256 != "unset";
> +
> +assert (stdenv.lib.assertOneOf "buildType" buildType [ "release" "debug" ]);
> +
> +assert (stdenv.lib.assertMsg (executables != { })

```suggestion
assert (lib.assertOneOf "buildType" buildType [ "release" "debug" ]);

assert (lib.assertMsg (executables != { })
```
