From: "koozz" <koozz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Mon, 06 Dec 2021 12:46:25 +0000
Message-ID: <146994.rc762975154@nixpkgs.nixlore.dev>
In-Reply-To: <146994.rc754286202@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.rc754286202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r762975154
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    click
> +    ruyaml
> +  ];
> +
> +  checkInputs = [
> +    pytest

This is the error with some info before and after.

```text
Rewriting #!/nix/store/k0z9n599k02hab8qjjp3ljw065iwjcvg-python3-3.9.6/bin/python3.9 to #!/nix/store/k0z9n599k02hab8qjjp3ljw065iwjcvg-python3-3.9.6
wrapping `/nix/store/p0d8y29l2048mlhsib62ksbkm1d6c7hc-python3.9-yamlfix-0.7.2/bin/yamlfix'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: yamlfix
pytestCheckPhase
Executing pytestCheckPhase
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: -n
  inifile: /build/yamlfix-0.7.2/pyproject.toml
  rootdir: /build/yamlfix-0.7.2

building of '/nix/store/cfx2vavjv8mcghj20liys8rpidzs511w-python3.9-yamlfix-0.7.2.drv': got EOF
building of '/nix/store/cfx2vavjv8mcghj20liys8rpidzs511w-python3.9-yamlfix-0.7.2.drv': woken up
building of '/nix/store/cfx2vavjv8mcghj20liys8rpidzs511w-python3.9-yamlfix-0.7.2.drv': build done
killing process 23531
builder process for '/nix/store/cfx2vavjv8mcghj20liys8rpidzs511w-python3.9-yamlfix-0.7.2.drv' finished
killing all processes running under uid '30001'
builder for '/nix/store/cfx2vavjv8mcghj20liys8rpidzs511w-python3.9-yamlfix-0.7.2.drv' failed with exit code 4
lock released on '/nix/store/p0d8y29l2048mlhsib62ksbkm1d6c7hc-python3.9-yamlfix-0.7.2.lock'
building of '/nix/store/cfx2vavjv8mcghj20liys8rpidzs511w-python3.9-yamlfix-0.7.2.drv': done
building of '/nix/store/cfx2vavjv8mcghj20liys8rpidzs511w-python3.9-yamlfix-0.7.2.drv': goal destroyed
error: build of '/nix/store/cfx2vavjv8mcghj20liys8rpidzs511w-python3.9-yamlfix-0.7.2.drv' failed
```

I am running NixOS 21.11 now, but I've had the same error on VoidLinux before.
I'm not familiar with pytestCheckHook, I do not know what it actually tries to run.

Can I find that command somewhere?
