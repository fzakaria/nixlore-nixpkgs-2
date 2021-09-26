From: "Creator54" <Creator54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydeck: init at 0.7.0
Date: Sun, 26 Sep 2021 19:53:33 +0000
Message-ID: <139542.rc716252647@nixpkgs.nixlore.dev>
In-Reply-To: <139542.rc716234310@nixpkgs.nixlore.dev>
References: <139542@nixpkgs.nixlore.dev> <139542.rc716234310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139542#discussion_r716252647
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.7.0";
> +
> +  src = pkgs.python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "1zi0gqzd0byj16ja74m2dm99a1hmrlhk26y0x7am07vb1d8lvvsy";
> +  };
> +
> +  doCheck = false; #can't find pytest

with `checkInputs = [ pytest ];` i still get same error with just as with `doCheck = true;`
tried adding `pytest` to `buildInputs`,`propagatedBuildInputs` still same

```
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
/nix/store/1rp4sajaq2gb2cf1s5iqw23l2bj30vlx-python3.9-setuptools-57.2.0/lib/python3.9/site-packages/setuptools/dist.py:697: UserWarning: Usage of dash-separated 'description-file' will not be supported in future versions. Please use the underscore name 'description_file' instead
  warnings.warn(
usage: nix_run_setup [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
   or: nix_run_setup --help [cmd1 cmd2 ...]
   or: nix_run_setup --help-commands
   or: nix_run_setup cmd --help

error: invalid command 'pytest'
builder for '/nix/store/3s3x33nygwz3qjhx7f7j9pza8q03jcmx-python3.9-pydeck-0.7.0.drv' failed with exit code 1
error: build of '/nix/store/3s3x33nygwz3qjhx7f7j9pza8q03jcmx-python3.9-pydeck-0.7.0.drv' failed
```
i saw `preCheck` so tried `preCheck =  [ pytest ];`
```
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
/nix/store/9jsp95c5r4pl1pdqzy9z405wj39czpwa-stdenv-linux/setup: line 87: /nix/store/c7n589hij1068fv58ycb72ijrr7nmrf0-python3.9-pytest-6.2.5: Is a directory
builder for '/nix/store/j93hs2dykcnmfpa9as0ykafw7464qswr-python3.9-pydeck-0.7.0.drv' failed with exit code 126
error: build of '/nix/store/j93hs2dykcnmfpa9as0ykafw7464qswr-python3.9-pydeck-0.7.0.drv' failed
```
