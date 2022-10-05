From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_teleport:_9.1.2_=E2=86=92_10.3.1,_enable_libfid?= =?utf-8?q?o2_support?=
Date: Wed, 05 Oct 2022 20:28:13 +0000
Message-ID: <194271.rc988325187@nixpkgs.nixlore.dev>
In-Reply-To: <194271.rc987786508@nixpkgs.nixlore.dev>
References: <194271@nixpkgs.nixlore.dev> <194271.rc987786508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194271#discussion_r988325187
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -97,31 +82,26 @@ buildGoModule rec {
> [...]
> -      make lib/web/build/webassets
> -
> -      cp -r ${rustDeps}/. .
> -    '';
> +  preBuild = ''
> +    mkdir -p build
> +    echo "making webassets"
> +    cp -r ${webassets}/* webassets/

Symlinking doesn’t work because it breaks upstream’s expectations about `..` from `webassets`.
