From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Sat, 22 Jul 2023 22:16:31 +0000
Message-ID: <244648.rc1271354114@nixpkgs.nixlore.dev>
In-Reply-To: <244648.patch.96636058993a@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev> <244648.patch.96636058993a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#discussion_r1271354114
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-dylib.sh b/pkgs/build-support/setup-hooks/patch-dylib.sh
> @@ -0,0 +1,55 @@
> +# The equivalent of patchelf but for .dylib / mach-o / shared libraries on macOS
> +#
> +# Patches the paths to shared library dependencies to use libs in the nix store.

Does anything prevent this hook from patching things like libSystem? Because that should never happen. Nor things that libSystem is composed of because that could lead to inconsistencies.
