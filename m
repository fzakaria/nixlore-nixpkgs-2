From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-nuget-deps: support netrc and private repositories
Date: Thu, 15 Jun 2023 13:48:46 +0000
Message-ID: <237926.r1481632410@nixpkgs.nixlore.dev>
In-Reply-To: <237926@nixpkgs.nixlore.dev>
References: <237926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237926#pullrequestreview-1481632410
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is definitely an important change that fixes one of my pain points with .NET in Nix, however it cannot be merged in the current state to nixpkgs, since I believe there are multiple problems with using `builtins.fetchurl` in `nixpkgs`.

You should instead make it so that `pkgs.fetchurl` is used by default, but a parameter allows using `builtins.fetchurl`. For starters, you can add ie. `private ? false` to `fetchNuGet` in `make-nuget-deps`, and change the fetcher based on that.

Thanks to that, we'll be able to use the builtin fetcher by setting `private = true;` in `deps.nix`. It will require manually editing the generated `deps.nix`, but it's a starter thats more likely to be accepted into nixpkgs.

Also updating `dotnet.section.md` to provide examples on how to setup `netrc` and all would be good.
