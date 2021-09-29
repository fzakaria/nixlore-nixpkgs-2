From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] common-updater-scripts: fixes
Date: Wed, 29 Sep 2021 14:36:36 +0000
Message-ID: <139913.rc718586135@nixpkgs.nixlore.dev>
In-Reply-To: <139913.patch.17d18904e2be@nixpkgs.nixlore.dev>
References: <139913@nixpkgs.nixlore.dev> <139913.patch.17d18904e2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139913#discussion_r718586135
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
> @@ -188,7 +188,7 @@ tempHash=$(printf '%0*d' "$hashLength" 0)
>  if [[ -n "$sri" ]]; then
>      # SRI hashes only support base64
>      # SRI hashes need to declare the hash type as part of the hash
> -    tempHash="$(nix to-sri --type "$oldHashAlgo" "$tempHash")"
> +    tempHash="$(nix hash to-sri --type "$oldHashAlgo" "$tempHash")"

The issue is that stable Nix does not support `hash` command so we need to detect it and use `to-sri` there.

```ShellSession
$ nix shell -f 'channel:nixos-unstable' nixUnstable -c nix hash to-sri --type "sha256" "0000000000000000000000000000000000000000000000000000000000000000"
sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
$ nix shell -f 'channel:nixos-unstable' nixUnstable -c nix to-sri --type "sha256" "0000000000000000000000000000000000000000000000000000000000000000"
error: 'to-sri' is not a recognised command
Try 'nix --help' for more information.
$ nix shell -f 'channel:nixos-unstable' nix -c nix to-sri --type "sha256" "0000000000000000000000000000000000000000000000000000000000000000"
warning: unknown setting 'experimental-features'
sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
$ nix shell -f 'channel:nixos-unstable' nix -c nix hash to-sri --type "sha256" "0000000000000000000000000000000000000000000000000000000000000000"
error: 'hash' is not a recognised command
Try 'nix --help' for more information.
```
