From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix build
Date: Mon, 22 May 2023 22:30:39 +0000
Message-ID: <233511.rc1201244641@nixpkgs.nixlore.dev>
In-Reply-To: <233511.patch.6347aba26aa8@nixpkgs.nixlore.dev>
References: <233511@nixpkgs.nixlore.dev> <233511.patch.6347aba26aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233511#discussion_r1201244641
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/thelounge/default.nix b/pkgs/applications/networking/irc/thelounge/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    runHook preConfigure
> +
> +    export HOME="$PWD"
> +
> +    fixup_yarn_lock yarn.lock
> +    yarn config --offline set yarn-offline-mirror ${finalAttrs.offlineCache}
> +    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
> +    patchShebangs node_modules

buildYarnPackage hooks when
