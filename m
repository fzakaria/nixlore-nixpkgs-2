From: "freshprince" <freshprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: add update script
Date: Mon, 02 Oct 2023 15:05:45 +0000
Message-ID: <182128.rc1342813633@nixpkgs.nixlore.dev>
In-Reply-To: <182128.patch.e18919219332@nixpkgs.nixlore.dev>
References: <182128@nixpkgs.nixlore.dev> <182128.patch.e18919219332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182128#discussion_r1342813633
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/update.sh b/pkgs/applications/editors/android-studio/update.sh
> @@ -0,0 +1,70 @@
> [...]
> +
> +    if [[ -n "$result" ]]; then
> +        echo "$result"
> +    else
> +        echo "could not find the latest $attribute for $channel"
> +        exit 1
> +    fi
> +}

```suggestion
#! nix-shell -I nixpkgs=./. -i bash -p jq nix-prefetch-scripts

set -euo pipefail

DEFAULT_NIX="$(realpath "./pkgs/applications/editors/android-studio/default.nix")"
RELEASES_JSON="$(curl --silent -L https://jb.gg/android-studio-releases-list.json)" 

# Available channels: Release/Patch (stable), Beta, Canary
getLatest() {
    local attribute="$1"
    local channel="$2"
    case "$channel" in
        "stable") local select='.channel == "Release" or .channel == "Patch"' ;;
        *) local select=".channel == \"${channel^}\"" ;;
    esac
    local result="$(echo "$RELEASES_JSON" \
        | jq -r ".content.item[] | select(${select}) | [.version, .${attribute}] | join(\" \")" \
        | sort --version-sort \
        | cut -d' ' -f 2- \
        | tail -n 1)"

    if [[ -n "$result" ]]; then
        echo "$result"
    else
        echo "could not find the latest $attribute for $channel"
        exit 1
    fi 
}       
``` 

URL is from https://plugins.jetbrains.com/docs/intellij/android-studio-releases-list.html

`xq` is converting XML to JSON to use `jq` so we can directly use `jq`. 

Also make sure that we always sort by `version` attribute.

Handle `Patch` channel for release in the function directly.
