From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Fri, 30 Sep 2022 08:37:01 +0000
Message-ID: <193033.rc984354339@nixpkgs.nixlore.dev>
In-Reply-To: <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r984354339
X-GitHub-Login: mdarocha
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

I think maybe we shpuld stop treating nuget.org specially, and start saving package url no matter the source.

If in any time in the future nuget.org decides to disable the v2 api (which is considered legacy), we are gonna have to save every package url in deps.nix, since you can't get the package url in v3 api without an additional network request.
