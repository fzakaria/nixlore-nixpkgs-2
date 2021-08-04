From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: build native modules
Date: Wed, 04 Aug 2021 14:47:14 +0000
Message-ID: <132601.rc682688051@nixpkgs.nixlore.dev>
In-Reply-To: <132601.patch.55682979d29a@nixpkgs.nixlore.dev>
References: <132601@nixpkgs.nixlore.dev> <132601.patch.55682979d29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132601#discussion_r682688051
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/seshat/default.nix b/pkgs/applications/networking/instant-messengers/element/seshat/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  yarnOfflineCache = (callPackage ./yarn.nix {}).offline_cache;
> +
> +  buildPhase = ''
> +    cd ..
> +    chmod u+w . ./yarn.lock
> +    export HOME=/tmp
> +    yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
> +    ${fixup_yarn_lock}/bin/fixup_yarn_lock yarn.lock

why isn't `fixup_yarn_lock` in `nativeBuildInputs`?
