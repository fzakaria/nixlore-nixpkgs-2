From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nuget-to-nix: small fixes, ryujinx: 1.1.213 -> 1.1.223
Date: Thu, 18 Aug 2022 20:32:27 +0000
Message-ID: <187150.rc949573045@nixpkgs.nixlore.dev>
In-Reply-To: <187150.patch.34281ff4791d@nixpkgs.nixlore.dev>
References: <187150@nixpkgs.nixlore.dev> <187150.patch.34281ff4791d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187150#discussion_r949573045
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ryujinx/updater.sh b/pkgs/applications/emulators/ryujinx/updater.sh
> @@ -75,16 +75,4 @@ fi
> [...]
> -mkdir nuget_tmp.packages
> -DOTNET_CLI_TELEMETRY_OPTOUT=1 dotnet restore Ryujinx.sln --packages nuget_tmp.packages
> -
> -nuget-to-nix ./nuget_tmp.packages >"$DEPS_FILE"
> -
> -popd
> -rm -r "$SRC"
> +$(nix-build -A ryujinx.fetch-deps --no-out-link) "$DEPS_FILE"

Github wont let me comment on the line since its too high above any changes, but https://github.com/NixOS/nixpkgs/pull/187150/files#diff-83a0ea3f9e13f2d6a738a3b9e2bb99b828c78f03af844e9371b762232320cffdR2 should be changed to:
```shell
#! nix-shell -I nixpkgs=./. -i bash -p coreutils gnused curl common-updater-scripts nix-prefetch-git jq
```
The `fetch-deps` script already propagates `nuget-to-nix` and the SDK.
