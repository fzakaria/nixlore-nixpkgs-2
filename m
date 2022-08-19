From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.combinePackages: refactor
Date: Fri, 19 Aug 2022 00:22:22 +0000
Message-ID: <187118.rc949698810@nixpkgs.nixlore.dev>
In-Reply-To: <187118.patch.01dd4610f8aa@nixpkgs.nixlore.dev>
References: <187118@nixpkgs.nixlore.dev> <187118.patch.01dd4610f8aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187118#discussion_r949698810
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -3,18 +3,29 @@ packages:
>  let cli = builtins.head packages;
>  in
>  assert lib.assertMsg ((builtins.length packages) != 0)

Shouldn't this be `< 1` instead of `!= 0`? This doesn't make much sense to me.

1 package being allowed is also kind of odd to me, seeing how the entire point of this function is to combine multiple. I guess it might be convenient for quickly changing stuff.
