From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Keyoxide web
Date: Tue, 27 Feb 2024 10:58:50 +0000
Message-ID: <200941.rc1504042042@nixpkgs.nixlore.dev>
In-Reply-To: <200941.patch.f6a25f94348b@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev> <200941.patch.f6a25f94348b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941#discussion_r1504042042
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/keyoxide-web/update.nix b/pkgs/servers/web-apps/keyoxide-web/update.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ,gnugrep
> +  ,yarn
> +  ,nix-prefetch
> +  ,prefetch-yarn-deps
> +}:
> +writeShellScript "update-keyoxide-web" ''
> +  set -xe
> +  export PATH="${lib.makeBinPath [ gnugrep coreutils curl wget jq common-updater-scripts yarn prefetch-yarn-deps ]}:$PATH"

It might be wise to use [`writeShellApplication`](https://ryantm.github.io/nixpkgs/builders/trivial-builders/#trivial-builder-writeShellApplication) and add these as `runtimeInputs` rather than setting the path like this.
