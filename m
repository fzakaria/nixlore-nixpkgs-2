From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Sat, 24 Jun 2023 00:48:58 +0000
Message-ID: <239382.rc1240550259@nixpkgs.nixlore.dev>
In-Reply-To: <239382.rc1240452440@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.rc1240452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240550259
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

As I said before, in cases such as shown in this PR, these libraries should be added as a sub-package of the package that use it. Similarly to how some packages in nixpkgs have a `wrapper.nix` that uses `callPackage` to import another package, without exposing it at the top level.

This would match what's happening currently with nugetDeps I think - each package has its own enclosed set of dependencies, not accessible from outside the package.

I can't think of any use case for packaging a dotnet library to expose it in nixpkgs, `dotnetPackages` style. That seems to me like going against how dotnet dependencies are structured, where each .NET app has dependencies unique to itself.
