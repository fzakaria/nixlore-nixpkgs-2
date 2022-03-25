From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.watchdog 2.0.0 is broken on darwin
Date: Fri, 25 Mar 2022 04:34:25 +0000
Message-ID: <113777.c1078645928@nixpkgs.nixlore.dev>
In-Reply-To: <113777@nixpkgs.nixlore.dev>
References: <113777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113777#issuecomment-1078645928
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used to create a Python virtualenv with my `flake.nix/shell.nix`, then just install `watchdog` directly with `pip` inside that virtualenv:

I mainly use this for `mkdocs`, and it **WAS** working correctly.

```nix
          buildInputs = with pythonPackages; [
            # Python requirements (enough to get a virtualenv going).
            virtualenvwrapper
            numpy 
          ];

          shellHook = ''
            # Allow the use of wheels.
            SOURCE_DATE_EPOCH=$(date +%s)
            VENV=./.virtualenv

            if test ! -d $VENV; then
              virtualenv $VENV
            fi
            source $VENV/bin/activate

            # Allow for the environment to pick up packages installed with virtualenv
            export PYTHONPATH=$VENV/${python.sitePackages}/:$PYTHONPATH
        '';
```

I don't have a mac currently, so can't say if it still works, but you can give it a try.
