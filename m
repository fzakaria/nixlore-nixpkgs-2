From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.combinePackages: refactor
Date: Fri, 19 Aug 2022 01:11:23 +0000
Message-ID: <187118.rc949715110@nixpkgs.nixlore.dev>
In-Reply-To: <187118.rc949698810@nixpkgs.nixlore.dev>
References: <187118@nixpkgs.nixlore.dev> <187118.rc949698810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187118#discussion_r949715110
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -3,18 +3,29 @@ packages:
>  let cli = builtins.head packages;
>  in
>  assert lib.assertMsg ((builtins.length packages) != 0)

Honestly, I didn't touch this part at all, I just kept it as is to avoid breaking any existing usages of it.
I assume it might be useful if you're programmatically determining the list of packages to be combined and in one edge case it has only 1 and you don't want to special case it to return the package directly.

Edit: nevermind what I said. Fixed
