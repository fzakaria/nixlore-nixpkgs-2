From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Fri, 14 Aug 2020 17:55:08 +0000
Message-ID: <94442.rc470771242@nixpkgs.nixlore.dev>
In-Reply-To: <94442.rc470502840@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev> <94442.rc470502840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#discussion_r470771242
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bw/env.nix b/pkgs/build-support/build-fhs-userenv-bw/env.nix
> @@ -0,0 +1,167 @@
> [...]
> +    export PKG_CONFIG_PATH=/usr/lib/pkgconfig
> +    export ACLOCAL_PATH=/usr/share/aclocal
> +
> +    ${profile}
> +  '';
> +
> +  # Compose /etc for the chroot environment
> +  etcPkg = stdenv.mkDerivation {

Sounds nice but I'd appteciate if we left that for another PR. This PR's one and only purpose is to reduce the scope of the change so that we can finally get it merged.

@raboof was actually waiting for the original PR to be merged and closed their PR for the mean time.
