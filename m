From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 13 Nov 2021 20:19:22 +0000
Message-ID: <133984.rc748761805@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.2c599ba5d0c4@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.2c599ba5d0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r748761805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/update.sh b/pkgs/applications/version-management/sourcehut/update.sh
> @@ -13,42 +16,59 @@ version() {
> [...]
> +  retry=true
> +  while "$retry"; do
> +    retry=false;
> +    exec < <(exec nix -L build -f "$root" sourcehut.python.pkgs."$1" 2>&1)
> +    while IFS=' :' read -r origin hash; do
> +      case "$origin" in
> +        (expected|specified) oldHash="$hash";;
> +        (got) sed -i "s|$oldHash|$(nix hash to-sri --type sha256 "$hash")|" "$default_nix"; retry=true; break;;

We don't need to convert the hash. It is fine to use whatever the daemon gives us.
