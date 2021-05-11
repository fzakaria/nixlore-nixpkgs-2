From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 05:34:47 +0000
Message-ID: <122374.c837853298@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-837853298
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to propose the following change.
Getting rid of the mix-bootstrap altogether and using the following steps
```
    buildInputs = buildInputs ++ [ elixir hex ];
    propagatedBuildInputs = beamDeps;

    configurePhase = attrs.configurePhase or ''
      runHook preConfigure

      # $ERL_LIBS is used by mix to find compiled dependencies
      # http://erlang.org/doc/man/code.html#code-path

      ${lib.concatStringsSep "\n" (map (dep: ''

        [[ $MIX_DEBUG -eq 1 ]] && echo "Setting dependencies for ${dep}"

        # some dependencies will compile into a shared directory
        # for example db_connection
        for env_path in $MIX_ENV shared
        do
          # elixir dependency
          if test -d ${dep}/_build/$env_path/lib ; then

            [[ $MIX_DEBUG -eq 1 ]] && echo "found _build dependency ${dep}"

            mkdir -p _build/$env_path/lib

            for dir in $(ls ${dep}/_build/$env_path/lib)
            do

              # check if another dependency hasn't already populated the path
              if ! test -e _build/$env_path/lib/$dir ; then

                [[ $MIX_DEBUG -eq 1 ]] && echo "linking _build deps $dir from path ${dep}/_build/$env_path/lib/$dir"

                ln -s ${dep}/_build/$env_path/lib/$dir _build/$env_path/lib/$dir

                addToSearchPath ERL_LIBS "${dep}/_build/$env_path/lib/$dir"

              fi

            done

          fi
        done

        # erlang dependencies
        if test -d ${dep}/lib/erlang/lib ; then

          [[ $MIX_DEBUG -eq 1 ]] && echo "found lib dependency ${dep}"

          mkdir -p lib/erlang/lib

          for dir in $(ls lib/erlang/lib)
          do

            # check if another dependency hasn't already populated the path
            if ! test -e lib/erlang/lib/$dir ; then
              [[ $MIX_DEBUG -eq 1 ]] && echo "linking lib deps $dir"

              ln -s ${dep}/lib/erlang/lib/$dir lib/erlang/lib/$dir

              addToSearchPath ERL_LIBS "${dep}/lib/erlang/lib/$dir"
            fi
          done
        fi

      '') beamDeps)}

      runHook postConfigure
    '';

    buildPhase = attrs.buildPhase or ''
      runHook preBuild

      export HEX_HOME="$TEMPDIR/hex"
      export MIX_HOME="$TEMPDIR/mix"

      mix compile --no-deps-check
      runHook postBuild
    '';

    installPhase = attrs.installPhase or ''
      runHook preInstall

      mkdir -p $out/_build
      # some dependencies will compile to a symlink
      # example: priv directory of phoenix
      cp -Lr _build $out

      if test -d lib ; then
        mkdir $out/lib
        # propagate erlang dependencies
        # resolve symlinks we created
        cp -Hrt lib $out
      fi

      runHook postInstall
    '';
```
