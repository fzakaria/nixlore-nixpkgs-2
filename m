From: "freshprince" <freshprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: add update script
Date: Mon, 02 Oct 2023 15:07:38 +0000
Message-ID: <182128.rc1342815685@nixpkgs.nixlore.dev>
In-Reply-To: <182128.patch.e18919219332@nixpkgs.nixlore.dev>
References: <182128@nixpkgs.nixlore.dev> <182128.patch.e18919219332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182128#discussion_r1342815685
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/update.sh b/pkgs/applications/editors/android-studio/update.sh
> @@ -0,0 +1,70 @@
> [...]
> +    if [[ "$channel" = "stable" ]]; then
> +        # Sometimes the latest stable version is published under the `patch` channel instead of `release`,
> +        # so we need to check if the latest version of the release channel isnt older than the patch channel
> +        local latestPatchVersion="$(getLatest "version" "patch")"
> +        if [[ "$(nix eval --expr "with import ./default.nix {}; lib.versionOlder \"${latestVersion}\" \"${latestPatchVersion}\"" --impure)" = "true" ]]; then
> +            latestVersion="$latestPatchVersion"
> +        fi
> +    fi

```suggestion
```

This could be handled in `getLatest`.
