From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Sun, 02 Oct 2022 18:44:44 +0000
Message-ID: <193033.rc985279724@nixpkgs.nixlore.dev>
In-Reply-To: <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r985279724
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -3,44 +3,80 @@
> [...]
> 
> -  if grep "$pkg_name" "$exclusions" > /dev/null; then
> -    continue
> -  fi
> +echo "{ fetchNuGet }: ["
> 
> -  pkg_sha256="$(nix-hash --type sha256 --flat --base32 "$(dirname "$pkg_spec")"/*.nupkg)"
> +cd "$1"

```suggestion
cd "$pkgs"
```
