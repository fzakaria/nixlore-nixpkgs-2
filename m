From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Fri, 30 Sep 2022 14:33:02 +0000
Message-ID: <193033.rc984660218@nixpkgs.nixlore.dev>
In-Reply-To: <193033.rc984354339@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.rc984354339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r984660218
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -3,44 +3,80 @@
> [...]
> +    done
> +
> +    if ! ${found-false}; then
> +      echo "couldn't find $package $version" >&2
> +      exit 1
> +    fi
> +
> +    if [[ "$source" != https://api.nuget.org/v3/index.json ]]; then

I definitely like the idea of getting rid of this special case.  I think I'd like that to be in a separate PR, just because this one was meant to show minimal changes in the lock files.

I was also toying with the idea of writing a fetcher that can use the actual source URLs (and do the v3 API stuff itself), possibly along with canonicalising them.  Then we could even have a mirror list with all the sources containing the package.
