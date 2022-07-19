From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] darwin.apple_sdk: remove print-reexports
Date: Tue, 19 Jul 2022 15:53:30 +0000
Message-ID: <182094.rc924683372@nixpkgs.nixlore.dev>
In-Reply-To: <182094.patch.b2c1491e3844@nixpkgs.nixlore.dev>
References: <182094@nixpkgs.nixlore.dev> <182094.patch.b2c1491e3844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182094#discussion_r924683372
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/rewrite-tbd/setup-hook.sh b/pkgs/os-specific/darwin/rewrite-tbd/setup-hook.sh
> @@ -0,0 +1,10 @@
> [...]
> +
> +checkTbdReexports() {
> +  local dir="$1"
> +
> +  while IFS= read -r -d $'\0' tbd; do
> +    echo "checkTbdRexports: checking re-exports in $tbd"
> +    rewrite-tbd -r "$NIX_STORE" "$tbd"
> +  done < <(find $prefix -type f -name '*.tbd' -print0)

Any reason the hook uses a different style from the apple_sdk installPhase? Very minor issue, feel free to ignore.
