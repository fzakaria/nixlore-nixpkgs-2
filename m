From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 18:48:43 +0000
Message-ID: <144949.rc744299998@nixpkgs.nixlore.dev>
In-Reply-To: <144949.patch.801d9162a29f@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev> <144949.patch.801d9162a29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#discussion_r744299998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -37,23 +41,25 @@ buildDotnetPackage rec {
>        "Mono\\.Addins\\.Setup"
>      ];
> 
> -    stripVersion = name: file: let
> -        match = ''<Reference Include="${name}([ ,][^"]*)?"'';
> -        replace = ''<Reference Include="${name}"'';
> -      in "sed -i -re 's/${match}/${replace}/g' ${file}\n";
> +    stripVersion = version: file:

```suggestion
    stripVersion = name: file:
```

that is a function variables unrelated to pname+version or name.
