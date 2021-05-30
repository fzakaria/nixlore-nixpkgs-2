From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: Init at 2021-06-13
Date: Sun, 30 May 2021 02:06:41 +0000
Message-ID: <121937.rc642006322@nixpkgs.nixlore.dev>
In-Reply-To: <121937.patch.7fc7a59e3c9c@nixpkgs.nixlore.dev>
References: <121937@nixpkgs.nixlore.dev> <121937.patch.7fc7a59e3c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121937#discussion_r642006322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/optparse-bash/default.nix b/pkgs/development/libraries/optparse-bash/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    libraryPrintf
> +  ];
> +
> +  preBuild = ''
> +    substituteInPlace optparse.bash \
> +      --replace sed "${librarySed}/bin/sed" \
> +      --replace awk "${libraryAwk}/bin/awk" \
> +      --replace printf "${libraryPrintf}/bin/printf"

```suggestion

  postPatch = ''
    substituteInPlace optparse.bash \
      --replace sed "${sed}/bin/sed" \
      --replace awk "${awk}/bin/awk" \
      --replace printf "${coreutils}/bin/printf"
```
