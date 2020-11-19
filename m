From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyro-ppl: fix build, unmark as broken
Date: Thu, 19 Nov 2020 18:41:24 +0000
Message-ID: <104269.rc527114610@nixpkgs.nixlore.dev>
In-Reply-To: <104269.rc527087616@nixpkgs.nixlore.dev>
References: <104269@nixpkgs.nixlore.dev> <104269.rc527087616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104269#discussion_r527114610
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-api/default.nix b/pkgs/development/python-modules/pyro-api/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit version pname;
> +    sha256 = "0rhd7p61pf2vvflbdixp7sygblvvl9qbqavxj27910lr79vl4fdz";
> +  };
> +
> +  checkPhase = ''
> +    python -c 'import pyroapi'
> +  '';

i tried this but it still runs the original `checkPhase` which attempts to run tests, which fail because they depend on `pyro-ppl` (which depend on this package). Not sure how this can be resolved
