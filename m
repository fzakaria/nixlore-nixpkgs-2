From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Thu, 17 Nov 2022 13:03:17 +0000
Message-ID: <193682.rc1025161066@nixpkgs.nixlore.dev>
In-Reply-To: <193682.rc1020975283@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.rc1020975283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1025161066
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, dotnetCorePackages
> +, marksman
> +, testVersion
> +}:
> +
> +buildDotnetModule rec {
> +  pname = "marksman";
> +  version = "2022-10-30";

I didn't manage to build it with this version.

1. Version starting with a string is not allowed in dotnet.
1. Looks like dotnet is using `Version` or `version` env to lookup a version, or a tag from project file. But in a build phase nix overrides even that:
https://github.com/NixOS/nixpkgs/blob/b457130e8a21608675ddf12c7d85227b22a27112/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh#L23-L25

And to be honest I don't like it much. I know about the rule:

> If a package is not a release but a commit from a repository, then the version attribute must be the date of that (fetched) commit. The date must be in `unstable-YYYY-MM-DD` format.

But it's not a random commit, it's a tagged release on github which happens to be a date. But yes, it looks like there is no traditional versioning for this project yet.

Any suggestions?
