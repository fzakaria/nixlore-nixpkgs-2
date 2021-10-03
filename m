From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] common-updater-scripts: fixes
Date: Sun, 03 Oct 2021 14:44:21 +0000
Message-ID: <139913.rc720839104@nixpkgs.nixlore.dev>
In-Reply-To: <139913.rc720835583@nixpkgs.nixlore.dev>
References: <139913@nixpkgs.nixlore.dev> <139913.rc720835583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139913#discussion_r720839104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
> @@ -188,7 +188,11 @@ tempHash=$(printf '%0*d' "$hashLength" 0)
>  if [[ -n "$sri" ]]; then
>      # SRI hashes only support base64
>      # SRI hashes need to declare the hash type as part of the hash
> -    tempHash="$(nix to-sri --type "$oldHashAlgo" "$tempHash")"
> +    if [ "$(nix hash --help)" ]; then

When we run it anyway we could also convert the hash on the first run, fallback if that fails and error if the fallback fails, too.

Also if we keep --help we probably can cache the output to not test it twice.
