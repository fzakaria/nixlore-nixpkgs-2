From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Tue, 26 Jul 2022 10:53:40 +0000
Message-ID: <181512.rc929818652@nixpkgs.nixlore.dev>
In-Reply-To: <181512.patch.a3fff0c94744@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev> <181512.patch.a3fff0c94744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#discussion_r929818652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -21,6 +22,11 @@ while read pkg_spec; do
>    { read pkg_name; read pkg_version; } < <(
>      # Build version part should be ignored: `3.0.0-beta2.20059.3+77df2220` -> `3.0.0-beta2.20059.3`
>      sed -nE 's/.*<id>([^<]*).*/\1/p; s/.*<version>([^<+]*).*/\1/p' "$pkg_spec")
> +
> +  if grep "$pkg_name" "$exclusions" > /dev/null; then
> +    continue;

```suggestion
    continue
```
