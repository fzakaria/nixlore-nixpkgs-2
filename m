From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Sun, 02 Oct 2022 18:48:40 +0000
Message-ID: <193033.rc985280246@nixpkgs.nixlore.dev>
In-Reply-To: <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r985280246
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -3,44 +3,80 @@
> [...]
> +      if [[ "$source" == "$used_source" ]]; then
> +        sha256="$(nix-hash --type sha256 --flat --base32 "$version/$package.$version".nupkg)"
> +        found=true
> +        break
> +      else
> +        if sha256=$(nix-prefetch-url "$url" 2>"$tmp"/error); then
> +          echo $package $version is available on $url, but was downloaded from ${base_addresses[$used_source]}$package/$version/$package.$version.nupkg 1>&2
> +          # exit 1

```suggestion
          echo "$package $version is available on $url, but was downloaded from ${base_addresses[$used_source]}$package/$version/$package.$version.nupkg" 1>&2
```
