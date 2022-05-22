From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.202 -> 6.0.300
Date: Sun, 22 May 2022 15:07:31 +0000
Message-ID: <173116.rc878882694@nixpkgs.nixlore.dev>
In-Reply-To: <173116.rc878599228@nixpkgs.nixlore.dev>
References: <173116@nixpkgs.nixlore.dev> <173116.rc878599228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173116#discussion_r878882694
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ryujinx/updater.sh b/pkgs/applications/emulators/ryujinx/updater.sh
> @@ -60,14 +60,15 @@ OLD_VERSION="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
> [...]
>  if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
> -    echo "Already up to date! Doing nothing"
> -    exit 0
> +    echo "Already up to date!"
> +    SHA="$(nix-prefetch-git https://github.com/ryujinx/ryujinx --rev "$COMMIT" --quiet | jq -r '.sha256')"
>  fi
>  
> -SHA="$(nix-prefetch-git https://github.com/ryujinx/ryujinx --rev "$COMMIT" --quiet | jq -r '.sha256')"

Yeah, this seemed like a bug, should be fixed.
