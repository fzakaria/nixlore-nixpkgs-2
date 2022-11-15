From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 15 Nov 2022 13:35:33 +0000
Message-ID: <189977.rc1022794430@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014347073@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014347073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1022794430
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swiftpm2nix/swiftpm2nix.sh b/pkgs/development/tools/swiftpm2nix/swiftpm2nix.sh
> @@ -0,0 +1,74 @@
> [...]
> +if [[ "$(jq .version $stateFile)" != "5" ]]; then
> +  echo >&2 "Unsupported $stateFile version"
> +  exit 1
> +fi
> +
> +# Iterate dependencies and prefetch.
> +sources=""
> +jq -r '.object.dependencies[] | "\(.subpath) \(.packageRef.location) \(.state.checkoutState.revision)"' $stateFile \

As in `jq` and `nix-prefetch-git`? I don't think that's necessary because nix provides those. Most scripts in nixpkgs use a nix-shell shebang, but in this case it's an installable (will work with `nix-shell -p swiftpm2nix`) wrapped to have those dependencies available.
