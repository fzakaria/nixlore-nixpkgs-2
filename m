From: "jokatzke" <jokatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use Globally Defined Python Environment While Inside Qtile
Date: Fri, 12 Aug 2022 07:45:51 +0000
Message-ID: <186243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186243
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is almost the same problem as described in #167328, but it only occurs while inside Qtile.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Declaratively define a global Python environment in ```configuration.nix```:
  ```nix
  environment.systemPackages = with pkgs; [
   (let
      my-python-packages = python-packages: with python-packages; [
        matplotlib
        numpy
        pandas
        scikit-learn
      ];
      python-with-my-packages = python3.withPackages my-python-packages;
    in
      python-with-my-packages)
];
```
2. Test the Python environment
```
$ python -c "import pandas"
```
3. Enable Qtile:
```nix
services.xserver.windowManager = {
  qtile = {
    enable = true;
  };
};
```
4. Log into Qtile
5. Run the test again
```
$ python -c "import pandas"
Traceback (most recent call last):
 File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'pandas'
```
### Expected behavior
I expected to be able to use the globally defined Python environment, regardless of which window manager I am currently using.

### Notify maintainers
@jonringer @kamilchm

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.2361.45c9736ed69`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186243
