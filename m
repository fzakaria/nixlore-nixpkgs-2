From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.11.1 -> 1.12.0, build from source
Date: Fri, 27 Oct 2023 10:20:11 +0000
Message-ID: <259901.rc1374367227@nixpkgs.nixlore.dev>
In-Reply-To: <259901.patch.e29677c5187b@nixpkgs.nixlore.dev>
References: <259901@nixpkgs.nixlore.dev> <259901.patch.e29677c5187b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259901#discussion_r1374367227
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-overrides/system-tray/default.nix b/pkgs/development/compilers/dart/package-overrides/system-tray/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +}:
> +
> +{
> +  preBuild = preBuild + ''
> +    # $PUB_CACHE/hosted is a symlink to a store path.
> +    mv $PUB_CACHE/hosted $PUB_CACHE/hosted_copy
> +    cp -HR $PUB_CACHE/hosted_copy $PUB_CACHE/hosted
> +    substituteInPlace $PUB_CACHE/hosted/pub.dev/system_tray-*/linux/tray.cc \

Normally patching the code like this would be a good solution, but modifying the package cache is a bit hacky. Would something like `patchelf --add-rpath` or `--add-needed` not work? The other alternative is adding to LD_LIBRARY_PATH.

This will be obsoleted by #263345 anyway, so I'm not too hung up on which solution we use for now.
