From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sjcl: init at 0.2.1
Date: Fri, 22 Apr 2022 18:47:44 +0000
Message-ID: <167951.rc856489040@nixpkgs.nixlore.dev>
In-Reply-To: <167951.patch.9a437e6b753e@nixpkgs.nixlore.dev>
References: <167951@nixpkgs.nixlore.dev> <167951.patch.9a437e6b753e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167951#discussion_r856489040
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sjcl/default.nix b/pkgs/development/python-modules/sjcl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3761ba01f9f049eaa2f67516054b7bfb2e27fe8bc7c9c630da7168fba58f0c57";
> +  };
> +
> +  propagatedBuildInputs = [ pycrypto ];
> +
> +  doCheck = false;

We enable tests for python packages since the ecosystem is quite fragile and we need to be able to notice breakages early or else.

The pypi sdist might not include them, but this should be verified. If that is the cae we might need to pull the source from GitHub using `fetchFromGitHub`

The check phase should look like so:

```nix
  checkPhase = ''
    runHook preCheck
    ${python.interpreter} -m unittest discover
    runHook postCheck
  '';
```

This requires `python` to be added to the function argument. Also note that we call `runHook` since the default `checkPhase` takes care of that, but we overwrite it, so we need that so `preCheck` and `postCheck` still work, if needed.
