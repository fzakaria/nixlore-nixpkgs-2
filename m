From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: build native modules
Date: Fri, 13 Aug 2021 12:30:34 +0000
Message-ID: <132601.rc688476392@nixpkgs.nixlore.dev>
In-Reply-To: <132601.rc682688051@nixpkgs.nixlore.dev>
References: <132601@nixpkgs.nixlore.dev> <132601.rc682688051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132601#discussion_r688476392
X-GitHub-Login: yu-re-ka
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

GitLab has the same mistake/improvement
