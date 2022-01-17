From: "skogsbrus" <skogsbrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package conflict: python packages & docker-compose
Date: Mon, 17 Jan 2022 14:01:23 +0000
Message-ID: <155373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155373
X-GitHub-Login: skogsbrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing docker-compose & Python packages from `pythonPackages39` in the same environment, Python is unable to import the installed packages.

### Steps To Reproduce

#### Affected packages

 I have verified the same behavior with the following packages:
- `python39Packages.wget`
- `python39Packages.tqdm`
-  `python39Packages.numpy`
- `python39Packages.networkx`
- `python39Packages.boto3`

##### Instructions

Note: this description uses psycopg2 as an example.

1. Create a file `shell.nix`:
```
# shell.nix
let
  pkgs = import <nixpkgs> {};
in pkgs.mkShell {
  buildInputs = with pkgs; [
    python39Packages.psycopg2
    docker-compose
  ];
}
```
2. Enter the shell:
```
$ nix-shell shell.nix
```
3. Import psycopg2
```
$ python -c 'import psycopg2'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'psycopg2'
$
```
4. Remove docker-compose from the shell file
5. Enter the shell
6. Import psycopg2
```
$ python -c 'import psycopg2'
$
```
### Expected behavior

Steps 5-6 above describe the expected behavior - having docker-compose in the same environment as these packages should not make the them unimportable.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

* I use NixOS with flakes, here is my lockfile: https://github.com/skogsbrus/os/blob/master/flake.lock
* I have tried different packages than `docker-compose`, but it is the only one triggering this behavior.

### Notify maintainers

* @Frostman, tagging you as you are listed as maintainer of `docker-compose`.
* Not sure who to tag from the Python side of things.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"home-manager-21.05, nixos-21.05.1542.268dee84298"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155373
