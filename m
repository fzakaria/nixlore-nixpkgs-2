From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Fri, 11 Aug 2023 08:21:11 +0000
Message-ID: <212328.rc1291044432@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1291043937@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1291043937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1291044432
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,352 @@
> [...]
> +    echo "${dart.version}" >$out/src/third_party/dart/sdk/version
> +
> +    python3 src/build/linux/sysroot_scripts/install-sysroot.py --arch=${constants.arch}
> +
> +    rm -rf $out/.cipd $out/.gclient $out/.gclient_entries $out/.gclient_previous_custom_vars $out/.gclient_previous_sync_commits
> +  '';
> +
> +  toolchain = runCommand "flutter-engine-toolchain-${version}" {

or even just a `symlinkJoin` might do?
