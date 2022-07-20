From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] darwin.apple_sdk: remove print-reexports
Date: Wed, 20 Jul 2022 06:08:11 +0000
Message-ID: <182094.rc925207813@nixpkgs.nixlore.dev>
In-Reply-To: <182094.rc924683372@nixpkgs.nixlore.dev>
References: <182094@nixpkgs.nixlore.dev> <182094.rc924683372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182094#discussion_r925207813
X-GitHub-Login: thefloweringash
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

No good reason. I think this version with null delimiters is technically more correct. I've used this style in both.
