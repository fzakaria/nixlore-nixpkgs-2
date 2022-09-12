From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet-sdk: fix elf auto patching, add tests, misc cleanup
Date: Mon, 12 Sep 2022 12:37:36 +0000
Message-ID: <190803.rc968364088@nixpkgs.nixlore.dev>
In-Reply-To: <190803.rc968033315@nixpkgs.nixlore.dev>
References: <190803@nixpkgs.nixlore.dev> <190803.rc968033315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190803#discussion_r968364088
X-GitHub-Login: corngood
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

Yeah, the assumption here is that if it's in /nix/store, we don't need to write it.  Previously it would just write it without a url, implying that it's available on api.nuget.org, which seems wrong.
