From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDotnetModule: several usability improvements
Date: Fri, 09 Sep 2022 13:00:24 +0000
Message-ID: <190403.rc967045153@nixpkgs.nixlore.dev>
In-Reply-To: <190403.rc966865209@nixpkgs.nixlore.dev>
References: <190403@nixpkgs.nixlore.dev> <190403.rc966865209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190403#discussion_r967045153
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -134,45 +150,87 @@ in stdenvNoCC.mkDerivation (args // {
> [...]
> +        export HOME=$(mktemp -td "XXXXXX-${pname}-home")
> +        mkdir -p "$HOME/nuget_pkgs"
> +
> +        store_src="${srcOnly args}"
> +        src="$(mktemp -td "XXXXXX-${pname}-src")"
> +        cp -rT "$store_src" "$src"
> +        chmod -R +w "$src"
> +        trap "rm -rf $src $HOME" EXIT

I'd say its preferable to keep that as the default behavior. In my experience a lot of errors are trivially fixable from the derivation, inspecting the state of the temporary files is not very useful a lot of the time. Having to manually delete the files in upon any error/abort seems like a bit of a pain.

Maybe we should add an `--keep-source` flag or something that would disable deleting them? That could also print the paths in the `trap`.
