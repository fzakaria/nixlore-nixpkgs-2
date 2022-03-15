From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Tue, 15 Mar 2022 12:30:47 +0000
Message-ID: <162548.c1067932233@nixpkgs.nixlore.dev>
In-Reply-To: <162548@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#issuecomment-1067932233
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! Adressed your comments :blush:

> Specifically, I think we should replace the current version with a version adapted from [this update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/roslyn/create-deps.sh), which would allow for custom NuGet repositories like [nuget2nix](https://github.com/winterqt/nuget2nix) does.

Totally agreed, that functionality should be added to `nuget-to-nix` as well. We currently use `fetchNuGet` in the lockfiles which is defined in [`make-nuget-deps`](https://github.com/NixOS/nixpkgs/blob/9c0dd184928e48d66a50291a7e0ee394029166ed/pkgs/build-support/dotnet/make-nuget-deps/default.nix), I think this should be replaced with a generic fetcher like `fetchFromNuGet` to make it more portable and avoid confusion with the ancient [`fetchnuget`](https://github.com/NixOS/nixpkgs/blob/9c0dd184928e48d66a50291a7e0ee394029166ed/pkgs/build-support/dotnet/fetchnuget/default.nix). That would allow a standard format for the lockfile which both `nuget2nix` and `nuget-to-nix` can use. I also want to make `nuget-to-nix` generate the package list from a dotnet lockfile, to be more consistent with their internals. I think we can embed some more metadata as well, which is always nice. It also needs a comment explaining how to regenerate the file in case `nugetDeps` is used, so that maintainers dont have to dig through the documentation. 

All in all the lockfile generation needs some work, its next up on my list. This PR only aims to get the basic fetching functionality in to minimise the diff, although of course changes to the generated lockfile would invalidate `nugetSha256`. Not sure if that should be blocking this PR.
