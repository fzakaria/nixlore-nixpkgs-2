From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.202 -> 6.0.300
Date: Fri, 20 May 2022 23:54:26 +0000
Message-ID: <173116.rc878600029@nixpkgs.nixlore.dev>
In-Reply-To: <173116.patch.5241fbb00cc9@nixpkgs.nixlore.dev>
References: <173116@nixpkgs.nixlore.dev> <173116.patch.5241fbb00cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173116#discussion_r878600029
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ryujinx/updater.sh b/pkgs/applications/emulators/ryujinx/updater.sh
> @@ -60,14 +60,15 @@ OLD_VERSION="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
>  
>  echo "comparing versions $OLD_VERSION -> $NEW_VERSION"
>  if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
> -    echo "Already up to date! Doing nothing"
> -    exit 0

Unless `--deps-only` is specified we do want to exit here.
