From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcetrail: 2019.3.46 -> 2020.2.43
Date: Tue, 27 Oct 2020 14:08:26 +0000
Message-ID: <95530.rc512722638@nixpkgs.nixlore.dev>
In-Reply-To: <95530.patch.f806d4c79ac2@nixpkgs.nixlore.dev>
References: <95530@nixpkgs.nixlore.dev> <95530.patch.f806d4c79ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95530#discussion_r512722638
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/python.nix b/pkgs/development/tools/sourcetrail/python.nix
> @@ -0,0 +1,68 @@
> [...]
> +    buildPythonPath "$pythonPath"
> +
> +    # FIXME: some tests are failing
> +    # PYTHONPATH="$program_PYTHONPATH:SourcetrailDB/build/bindings_python" \
> +    #   ${python}/bin/python test.py
> +    PYTHONPATH="$program_PYTHONPATH:SourcetrailDB/build/bindings_python" \
> +      ${python}/bin/python test_shallow.py
> +  '';

Sorry for the last minute change, but I added a `checkPhase` for the python indexer. Parts of it are currently disabled.
