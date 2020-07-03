From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kaggle: init at 1.5.6
Date: Fri, 03 Jul 2020 08:55:48 +0000
Message-ID: <92147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92147
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds the `kaggle` package, which can be used to interact with the API for https://www.kaggle.com/.

Note that if you try to build and run this, you will be presented with an error message like the following:
```console
$ nix-build -A kaggle
$ ./result/bin/kaggle  --help
Traceback (most recent call last):
  File "/nix/store/5hxdnnyg76klxwwfdvh31n92mlkhkvgb-python3.8-kaggle-1.5.6/bin/.kaggle-wrapped", line 6, in <module>
    from kaggle.cli import main
  File "/nix/store/5hxdnnyg76klxwwfdvh31n92mlkhkvgb-python3.8-kaggle-1.5.6/lib/python3.8/site-packages/kaggle/__init__.py", line 23, in <module>
    api.authenticate()
  File "/nix/store/5hxdnnyg76klxwwfdvh31n92mlkhkvgb-python3.8-kaggle-1.5.6/lib/python3.8/site-packages/kaggle/api/kaggle_api_extended.py", line 147, in authenticate
    raise IOError('Could not find {}. Make sure it\'s located in'
OSError: Could not find kaggle.json. Make sure it's located in /home/user/.kaggle. Or use the environment method.
```
You have to actually create the `~/.kaggle/kaggle.json` file as described in the [README.md](https://github.com/Kaggle/kaggle-api).

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92147
base-commit: 1a0b923a6d2c406e51a7002ddaf14110fc0ca925
