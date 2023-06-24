From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Sat, 24 Jun 2023 08:07:30 +0000
Message-ID: <239382.rc1240637551@nixpkgs.nixlore.dev>
In-Reply-To: <239382.rc1240452440@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.rc1240452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240637551
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -172,6 +172,27 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
>      };
>    };
>  
> +  csharp-language-server-protocol = buildDotnetModule rec {

Well we would have to actually research how much common libraries are there between packages. And remember a library can be considered common between two packages only if they use the exact same nuget (name + version + hash). I have a feeling that there isn't actually much stuff shared excluding the SDK specific nugets, which of course should be built from source along with the entire .NET SDK.

To have all the used nuget dependencies in nixpkgs, we would need to maintain probably all of NuGet.org, and keep a couple versions of each package, and that number will increase with every package added to nixpkgs.

While building everything from source is a great goal, I don't think is realistic. We have to consider that nuget.org dependencies behave more like Rust, Go or Node dependencies, and less like ie. C libraries - modern .NET projects define every dependency version explicitly, instead of giving a wide supported version range, and trying to overwrite used dependencies will create problems not found upstream. And from what I noticed in nixpkgs, they use a similar approach to `buildDotnetModule`, where they download the dependencies from upstream. Trying to package every dependency in nixpkgs top-level will probably result in an unusable mess similar to `node-packages.nix` or `dotnetPackages`, which I'm working on getting rid of.

One approach we could try is adding a new option to `nuget-to-nix`, that tries to use `buildDotnetModule` to build a nuget from source instead of `fetchNuget`. I think NuGet.org has metadata about source code, so it _may_ be doable. But I still think that it will be very hard to implement, since almost every NuGet library has some quirks as to how it's built. And thanks to how Nix works, if two packages use the exact same source-built dependency, it won't duplicate it in the Nix store (this already happens with the generated `deps.nix`).

For now, I'm all for this PR to allow patching dependencies when needed, but let's keep any source-build dependencies next to their packages, and out of top-level, so that we don't introduce another hard to maintain mess of packages.
