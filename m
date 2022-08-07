From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Sun, 07 Aug 2022 20:21:34 +0000
Message-ID: <185327.rc939717911@nixpkgs.nixlore.dev>
In-Reply-To: <185327.patch.a51403e1f583@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev> <185327.patch.a51403e1f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#discussion_r939717911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -279,6 +198,13 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
> [...]
>        rm -f $out/lib/dotnet/${pname}/dafny{,-server}
> +
> +      mv "$out/bin/Dafny" "$out/bin/dafny"
> +
> +      rm -f "$out/bin"/System.* "$out/bin"/Microsoft.*
> +      rm -f "$out/bin"/NUnit3.* "$out/bin"/coverlet.*
> +      rm -f "$out/bin"/ThirdPartyNotices.txt
> +      rm -f "$out/bin"/XUnitExtensions

```suggestion
      rm -f $out/bin/{coverlet,Microsoft,NUnit3,System}.*
      rm -f $out/bin/{ThirdPartyNotices.txt,XUnitExtensions}
```
