From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Fri, 23 Jun 2023 22:09:34 +0000
Message-ID: <239382.rc1240452440@nixpkgs.nixlore.dev>
In-Reply-To: <239382.patch.8cc47e589d18@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.patch.8cc47e589d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240452440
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

Please don't add stuff to `dotnetPackages`, I'm trying to get rid of it :)

Since this package is completely related to `omnisharp-roslyn` and has no value outside of it, I think a better place to put it would be under the `omnisharp-roslyn` folder.

Also don't expose it in `all-packages.nix`, just import it in `omnisharp-roslyn/default.nix` using `callPackage`.
