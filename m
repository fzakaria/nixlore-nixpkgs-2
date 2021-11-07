From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 11:13:56 +0000
Message-ID: <144949.rc744241236@nixpkgs.nixlore.dev>
In-Reply-To: <144949.patch.fa5e6836400e@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev> <144949.patch.fa5e6836400e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#discussion_r744241236
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/comical/default.nix b/pkgs/applications/graphics/comical/default.nix
> @@ -1,13 +1,16 @@
> [...]
> -    url = "mirror://sourceforge/comical/${name}.tar.gz";
> +    url = "mirror://sourceforge/comical/comical-${version}.tar.gz";
>      sha256 = "0b6527cc06b25a937041f1eb248d0fd881cf055362097036b939817f785ab85e";
>    };
> +
>    buildInputs = [ wxGTK util-linux zlib ];
> -  preBuild="makeFlags=\"prefix=$out\"";
> +  preBuild = "makeFlags=\"prefix=$out\"";

```suggestion
  makeFlags = [ "prefix=${placeholder "out"}" ];
```
