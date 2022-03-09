From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: sort output not the input
Date: Wed, 09 Mar 2022 15:59:32 +0000
Message-ID: <162187.rc822812872@nixpkgs.nixlore.dev>
In-Reply-To: <162187.patch.bbcb7d3d34ca@nixpkgs.nixlore.dev>
References: <162187@nixpkgs.nixlore.dev> <162187.patch.bbcb7d3d34ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162187#discussion_r822812872
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -17,7 +18,10 @@ while read pkg_spec; do
> [...]
> 
> -  echo "  (fetchNuGet { pname = \"$pkg_name\"; version = \"$pkg_version\"; sha256 = \"$pkg_sha256\"; })"
> -done < <(find $1 -name '*.nuspec' | sort)
> +  echo "  (fetchNuGet { pname = \"$pkg_name\"; version = \"$pkg_version\"; sha256 = \"$pkg_sha256\"; })" >> ${tmpfile}
> +done < <(find $1 -name '*.nuspec')
> +
> +LC_ALL=C sort --ignore-case ${tmpfile}
> +rm ${tmpfile}

```suggestion
```
Not needed anymore with the trap
