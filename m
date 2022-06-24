From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Fri, 24 Jun 2022 10:12:22 +0000
Message-ID: <176812.rc905924743@nixpkgs.nixlore.dev>
In-Reply-To: <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r905924743
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "github.com/mgechev/revive/cli.version=${version}"
> +    "-X"
> +    "github.com/mgechev/revive/cli.date=2022-06-22"
> +    "-X"
> +    "github.com/mgechev/revive/cli.commit=23828cc39d4f91b69247bdea0ab4903bd6c1912e"
> +    "-X"
> +    "github.com/mgechev/revive/cli.builtBy=nixpkgs"
> +  ];

```suggestion
  ldflags = [
    "-s"
    "-w"
    "-X github.com/mgechev/revive/cli.version=v${version}"
    "-X github.com/mgechev/revive/cli.builtBy=nix"
  ];
```

`-s` and `-w` for smaller build

put `-X` and value in line

I'd strongly recommend against putting commit and date by hand as anyone else updating will miss it

You can either leave commit and date out
Leave commit but set date to 1970-01-01
Or add the date and commit like so:

In `fetchFromGitHub`:
```
    # populate values that require us to use git. By doing this in postFetch we
    # can delete .git afterwards and maintain better reproducibility of the src.
    leaveDotGit = true;
    postFetch = ''
      cd "$out"
      git rev-parse HEAD > $out/COMMIT
      # 0000-00-00T00:00:00Z
      date -u -d "@$(git log -1 --pretty=%ct)" "'+%Y-%m-%d %H:%M UTC'" > $out/SOURCE_DATE_EPOCH
      find "$out" -name .git -print0 | xargs -0 rm -rf
    '';
```
and

```
  # ldflags based on metadata from git and source
  preBuild = ''
    ldflags+=" -X github.com/anchore/grype/internal/version.gitCommit=$(cat COMMIT)"
    ldflags+=" -X github.com/anchore/grype/internal/version.buildDate=$(cat SOURCE_DATE_EPOCH)"
  '';
```



Also please note I changed the date format since what you added was different to the makefile

https://github.com/mgechev/revive/blob/master/Makefile#L7

Also the git tag has a v prefix

https://github.com/mgechev/revive/blob/master/Makefile#L6

And since their value for `builtBy` is `makefile` maybe it should be `nix` rather than `nixpkgs` since the build tool is `nix`
