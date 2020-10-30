From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nestedtext: init at 1.2
Date: Fri, 30 Oct 2020 04:37:33 +0000
Message-ID: <101109.rc514843489@nixpkgs.nixlore.dev>
In-Reply-To: <101109.patch.050aad187bc9@nixpkgs.nixlore.dev>
References: <101109@nixpkgs.nixlore.dev> <101109.patch.050aad187bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101109#discussion_r514843489
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inform/default.nix b/pkgs/development/python-modules/inform/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "inform";
> +  version = "1.23.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0dvc5klbnbryrvspp45nmlg02g40j7xspcz7lqsm0c0dj0z29zdz";
> +  };
> +

```suggestion

  nativeBuildInputs = [ pytestrunner ];
```
```
builder for '/nix/store/3ylxbmih5xcghhcpcyzy13q7q1i34qdj-python3.8-inform-1.23.0.drv' failed with exit code 1; last 10 log lines:
      dist = best[req.key] = env.best_match(
    File "/nix/store/2harf52n7qchz467wlpr6k0f2x5wyzl6-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/pkg_resources/__init__.py", line 1065, in best_match
      return self.obtain(req, installer)
    File "/nix/store/2harf52n7qchz467wlpr6k0f2x5wyzl6-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/pkg_resources/__init__.py", line 1077, in obtain
      return installer(requirement)
    File "/nix/store/2harf52n7qchz467wlpr6k0f2x5wyzl6-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/setuptools/dist.py", line 754, in fetch_build_egg
      return fetch_build_egg(self, req)
    File "/nix/store/2harf52n7qchz467wlpr6k0f2x5wyzl6-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/setuptools/installer.py", line 130, in fetch_build_egg
      raise DistutilsError(str(e))
  distutils.errors.DistutilsError: Command '['/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3.8', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpiyi41mel', '--quiet', 'pytest-runner>=2.0']' returned non-zero exit status 1.
cannot build derivation '/nix/store/264qfdbrrhjcs3cx3pbd8xcd33qy90ak-python3.8-nestedtext-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nlh2dcjz47pf7wf9qin07lc14s6hs16x-env.drv': 6 dependencies couldn't be built
```
