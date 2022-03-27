From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Sun, 27 Mar 2022 21:55:50 +0000
Message-ID: <165781.c1080026804@nixpkgs.nixlore.dev>
In-Reply-To: <165781@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#issuecomment-1080026804
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the headless build, are you sure you want to include this? I'd rather omit it, since even the non-server version is able to host games.

It's an option they offer so I tried to implement it. [This](https://github.com/varnholt/dynablaster_revenge/blob/75538ac3f1080fbdf91c58b533e487ceb6eb2aec/linux/readme.linux#L58-L59) says that the server should automagically fall back to a GUI-less mode but I can't confirm that, maybe the build they're referring to there differs from the current repo state.
![image](https://user-images.githubusercontent.com/23431373/160301851-8793d7f8-ac0c-4ef0-97fb-dae2da046e13.png)

If that's not important to you then feel free to leave out the headless stuff.

> Very nice would have been to include the two binaries (client and server) into one single package, but I could not figure out how the nix syntax should have been for this solution.

You could chain the required commands via `post{Configure,Build,Install}` phases: (not tested, from memory & grepping the repo)

```nix
postConfigure = ''
  pushd ../server
  qmake "${qmakeFlags[@]}"
  popd
'';

postBuild = ''
  make -C ../server $buildFlags ''${enableParallelBuilding:+-j$NIX_BUILD_CORES -l$NIX_BUILD_CORES}
'';

installPhase = ''
  # regular client stuff here
  install -m755 {../server,$out/bin}/dynablaster-server
  # etc
'';
```

(If you want to do this without nuking Darwin support then you'll need to build the server by default, the client via these `post*` phases behind `lib.optionalString (!stdenv.isDarwin)` checks and adjust the `meta.mainProgram` based on the `isDarwin`)

Or build both individually & combine them with a [`symlinkJoin`](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-symlinkJoin), but that's abit overkill IMO.

But since the client doesn't work on Darwin that may end up being more confusing than helpful, so I'd still be in favour of keeping them separate packages. If you search the game title you would get both packages listed so the dedicated server shouldn't exactly be hard to find for those that need it.
