From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: init at 0.12.0
Date: Sun, 26 Mar 2023 11:06:13 +0000
Message-ID: <222727.rc1148530831@nixpkgs.nixlore.dev>
In-Reply-To: <222727.rc1148530039@nixpkgs.nixlore.dev>
References: <222727@nixpkgs.nixlore.dev> <222727.rc1148530039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222727#discussion_r1148530831
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +, fetchFromGitHub
> +, fixup_yarn_lock
> +, electron_23
> +, makeDesktopItem
> +,
> +}:
> +
> +stdenv.mkDerivation (self: {

The code is generally migrated from the nix expression for `element-desktop`. I tried `mkYarnPackage` at first, but it seems to be triggering a bug in the dependency resolution of yarn. To be concise, the package `ws` resolved to a version that was not cached by `fetchYarnDeps`. Hence, I have to fix the lock file manually by applying a patch (`./patches/fix-yarn-lock-deterministic.patch`).
