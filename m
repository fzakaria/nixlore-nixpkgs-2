From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Sun, 11 Jun 2023 21:38:44 +0000
Message-ID: <236382.rc1225933625@nixpkgs.nixlore.dev>
In-Reply-To: <236382.rc1225910593@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.rc1225910593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1225933625
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5003,7 +5005,8 @@ with pkgs;
>    texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
>  
>    # TeX Live; see https://nixos.org/nixpkgs/manual/#sec-language-texlive
> -  texlive = recurseIntoAttrs (callPackage ../tools/typesetting/tex/texlive { });
> +  texlive = recurseIntoAttrs (callPackage ../tools/typesetting/tex/texlive/frozen.nix { });

There already are a lot of files here and I feel like this makes it even less obvious where what is as this breaks up the symmetry between the two versions and replaces `default.nix` with a mostly empty file just containing version information. How do you feel about the following layout:

```
├── bin.nix
├── combine.nix
├── generate-fixed-hashes.nix
├── latest
│   ├── default.nix
│   ├── fixed-hashes.nix
│   ├── tlpdb.nix
├── make-texlive.nix
├── make-texlive-packages.nix
├── stable
│   ├── default.nix
│   ├── fixed-hashes.nix
│   ├── tlpdb.nix
├── tl2nix.sed
└── UPGRADING.md
```

Version specific stuff is put into subdirectories whereas `make-texlive.nix` becomes a generic function that builds the texlive(_latest) scope. The code that builds the texlive packages (currently `tl` in `default.nix`) is extracted into a separate file `make-texlive-packages`.

The entry points called in `all-packages.nix` are moved into the subdirectories and call `make-texlive.nix`, with the version-specific stuff, possibly applying overrides.
