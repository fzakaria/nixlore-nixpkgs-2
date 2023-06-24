From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Sat, 24 Jun 2023 00:18:39 +0000
Message-ID: <239382.rc1240536604@nixpkgs.nixlore.dev>
In-Reply-To: <239382.rc1240452440@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.rc1240452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240536604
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

It's not going to end up in this PR.  It's just here to demonstrate the other changes.  However, it's not specific to `omnisharp-roslyn`.  It's just a library for LSP servers.  In the case that we want to package random dotnet libraries, where do you think they should live?
