From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Mon, 27 Mar 2023 07:22:41 +0000
Message-ID: <222633.rc1148889712@nixpkgs.nixlore.dev>
In-Reply-To: <222633.rc1148462389@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.rc1148462389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1148889712
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +      homepage = "https://etlegacy.com";
> +      platforms = [ "i686-linux" "x86_64-linux" ];
> +      license = licenses.gpl3;
> +      maintainers = with maintainers; [ ashleyghooper ];
> +    };
> +  };
> +in runCommand pkgname { buildInputs = [ makeWrapper ]; } ''
> +  BIN=$out/bin

Thanks for clarifying. This game is cross platform and expects to find the resource files to be located with the game binary.

The directory structure once built looks like below.

```
/nix/store/w2wi7l2apzmq28501z290gvzmda96va4-etlegacy-2.81.1
├── etl.i386
├── etmain
│   ├── campaigncycle.cfg
│   ├── etl_server.cfg
│   ├── etl_server_comp.cfg
│   ├── legacy.cfg
│   ├── lmscycle.cfg
│   ├── mapvotecycle.cfg
│   ├── mapvoteplayerscount.cfg
│   ├── objectivecycle.cfg
│   ├── pak0.pk3 -> /nix/store/595dvac3wlnwql05layq72fhi0wpzraz-pak0.pk3
│   ├── pak1.pk3 -> /nix/store/5dhgs44wjjz2r175ksavbhzmrjw1r1qp-pak1.pk3
│   └── pak2.pk3 -> /nix/store/yszmhgv605chj3dn9flazcaggyfrwsb5-pak2.pk3
├── legacy
│   ├── description.txt
│   ├── legacy_2.81.1.pk3
│   └── qagame.mp.i386.so
├── librenderer_opengl1_i386.so
```

Having the `runCommand` as output is so that we can create a wrapper script that changes directory to where the `gamedir` abstraction that produces the above is located in the nix store before calling the main binary (`etl.i386` or `etl.x86_64`), otherwise the game fails to start because it is unable to find the resource files. And it also propagates the XDG `.desktop` files into `share/` and gets the main binary into `$PATH` so that they can find it.

I think moving the `runCommand` logic up into the `postInstall` phase would create a circular dependency, because we won't know the output of `gamedir` until `gamedir` is built, specifically here:

```
makeWrapper ${gamedir}/$EXE $BIN/$EXE --chdir ${gamedir}
```

In light of the above, is there a better way we could be approaching this though?
