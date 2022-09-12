From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet-sdk: fix elf auto patching, add tests, misc cleanup
Date: Mon, 12 Sep 2022 06:40:00 +0000
Message-ID: <190803.rc968033315@nixpkgs.nixlore.dev>
In-Reply-To: <190803.patch.c91f7dd64abc@nixpkgs.nixlore.dev>
References: <190803@nixpkgs.nixlore.dev> <190803.patch.c91f7dd64abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190803#discussion_r968033315
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -30,7 +30,9 @@ while read pkg_spec; do
>    pkg_sha256="$(nix-hash --type sha256 --flat --base32 "$(dirname "$pkg_spec")"/*.nupkg)"
>  
>    pkg_src="$(jq --raw-output '.source' "$(dirname "$pkg_spec")/.nupkg.metadata")"
> -  if [[ $pkg_src != https://api.nuget.org/* ]] && [[ ! -d $pkg_src ]]; then
> +  if [[ -d $pkg_src ]]; then
> +      continue

I'm assuming in the case this is a directory the dependencies are contained in the source itself, is that right?
