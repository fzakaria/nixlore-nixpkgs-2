From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Fri, 05 Nov 2021 14:45:20 +0000
Message-ID: <144424.rc743724023@nixpkgs.nixlore.dev>
In-Reply-To: <144424.patch.c58d51d6f6be@nixpkgs.nixlore.dev>
References: <144424@nixpkgs.nixlore.dev> <144424.patch.c58d51d6f6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144424#discussion_r743724023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/updater.sh b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
> @@ -0,0 +1,34 @@
> [...]
> +if [[ "$new_version" == "$old_version" ]]; then
> +  echo "Already up to date!"
> +  exit 0
> +fi
> +
> +cd ../../../..
> +update-source-version ArchiSteamFarm "$new_version"
> +store_src="$(nix-build . -A ArchiSteamFarm.src --no-out-link)"

```suggestion
store_src="$(nix-build -A ArchiSteamFarm.src --no-out-link)"
```
