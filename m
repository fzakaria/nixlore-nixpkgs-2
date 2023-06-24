From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Sat, 24 Jun 2023 00:55:31 +0000
Message-ID: <239382.rc1240552995@nixpkgs.nixlore.dev>
In-Reply-To: <239382.rc1240452440@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.rc1240452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240552995
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -172,6 +172,27 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
>      };
>    };
>  
> +  csharp-language-server-protocol = buildDotnetModule rec {

Well the goal for me is source-builds of dotnet software.  I don't see how what you're describing scales when there are common libraries.  I'd like to build as much as possible without pulling binaries from nuget.
