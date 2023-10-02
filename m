From: "freshprince" <freshprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: add update script
Date: Mon, 02 Oct 2023 15:32:29 +0000
Message-ID: <182128.rc1342850054@nixpkgs.nixlore.dev>
In-Reply-To: <182128.patch.e18919219332@nixpkgs.nixlore.dev>
References: <182128@nixpkgs.nixlore.dev> <182128.patch.e18919219332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182128#discussion_r1342850054
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/update.sh b/pkgs/applications/editors/android-studio/update.sh
> @@ -0,0 +1,70 @@
> [...]
> +
> +    local latestHash="$(nix-prefetch-url --quiet "https://dl.google.com/dl/android/studio/ide-zips/${latestVersion}/android-studio-${latestVersion}-linux.tar.gz")"
> +    local localHash="$(nix eval --raw --file . androidStudioPackages."${channel}".unwrapped.src.drvAttrs.outputHash)"
> +    sed -i "s/${localHash}/${latestHash}/g" "${DEFAULT_NIX}"
> +
> +    # Match the formatting of default.nix: `version = "2021.3.1.14"; # "Android Studio Dolphin (2021.3.1) Beta 5"`
> +    local versionString="${latestVersion}\"; # \"$(getLatest "name" "${channel}")\""
> +    sed -i "s/${localVersion}.*/${versionString}/g" "${DEFAULT_NIX}"

```suggestion
    local localVersion="$(nix --extra-experimental-features nix-command eval --raw --file . androidStudioPackages."${channel}".version)"
    if [[ "${latestVersion}" == "${localVersion}" ]]; then
        echo "$channel is already up to date!"
        return 0
    fi
    echo "updating $channel from $localVersion to $latestVersion"

    local latestHash="$(nix-prefetch-url "https://dl.google.com/dl/android/studio/ide-zips/${latestVersion}/android-studio-${latestVersion}-linux.tar.gz")"
    local latestSri="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$latestHash")"
    local localHash="$(nix --extra-experimental-features nix-command eval --raw --file . androidStudioPackages."${channel}".unwrapped.src.drvAttrs.outputHash)"
    sed -i "s~${localHash}~${latestSri}~g" "${DEFAULT_NIX}"

    # Match the formatting of default.nix: `version = "2021.3.1.14"; # "Android Studio Dolphin (2021.3.1) Beta 5"`
    local versionString="${latestVersion}\"; # \"$(getLatest "name" "${channel}")\""
    sed -i "s~${localVersion}.*~${versionString}~g" "${DEFAULT_NIX}"
```

Calculate SRI from Hash and use that as hash.
Use `~` as delimiter for `sed` since `/` is part of the hash.
