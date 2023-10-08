From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python `setuptoolsShellHook` is broken due to now-missing `pip`
Date: Sun, 08 Oct 2023 18:31:52 +0000
Message-ID: <259812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259812
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `nix-shell` or `nix develop` to run a dev shell in a directory which has a `setup.py` file and that shell is for that package, `pip` is automatically used to install the package in editable mode for quick and easy development. This is a very useful feature that was broken recently.

I bisected the break down to 6c85fff302615c62bf4f632bca661bc48298b0a3 or thereabouts, which makes sense looking at the changes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download and extract  [example.zip](https://github.com/NixOS/nixpkgs/files/12841398/example.zip)
2. Run `nix-shell` in the extracted directory with the `shell.nix`
3. Observe that the following output is reported:
```
Executing setuptoolsShellHook
/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/bin/python3.10: No module named pip
Finished executing setuptoolsShellHook
```
4. Observe that the `hello` command the shell should have installed is not found.

### Expected behavior
This worked back on commit e.g. 98da3dd0de6660d4abed7bb74e748694bd803413 .

Expected output:
```
Executing setuptoolsShellHook
Obtaining file:///home/<user>/example
  Preparing metadata (setup.py) ... done
Installing collected packages: hello
  Running setup.py develop for hello
Successfully installed hello-0.0.1

[notice] A new release of pip is available: 23.0.1 -> 23.2.1
[notice] To update, run: python3.10 -m pip install --upgrade pip
Finished executing setuptoolsShellHook
```
It's also expected that the `hello` command be found and print `hello` when run.

### Additional context

I tried to resolve this issue by adding `pip` as an input [here](https://github.com/NixOS/nixpkgs/blob/398ccb45923cb2bb7129b359b2b863f218911e54/pkgs/development/interpreters/python/hooks/default.nix#L171) but could not work out how to without causing infinite recursion.

### Notify maintainers

@FRidh @mweinelt @K900 @tjni

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259812
