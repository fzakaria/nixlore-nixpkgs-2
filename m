From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: can't change cache and log directories
Date: Mon, 24 Aug 2020 16:45:28 +0000
Message-ID: <96191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96191
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following this PR #85862, the cache and log directories of nginx were hardcoded to `var/cache` and `var/log` respectively.

Because those locations are read-only for non-sudo users, I can't run `nginx` as a local user and I can't seem to change those paths.

**To Reproduce**

Here is my `shell.nix`:

```
let
  pkgs = import (builtins.fetchGit {
    name = "nixos-unstable-2020-08-24";
    url = "https://github.com/nixos/nixpkgs-channels/";
    ref = "refs/heads/nixos-unstable";
    rev = "c59ea8b8a0e7f927e7291c14ea6cd1bd3a16ff38";
  }) {};

in
  pkgs.mkShell {
    buildInputs = [
      pkgs.nginx
    ];
}
```

Commands to run in the same directory as the `shell.nix`:

```
$ nix-shell
$ nginx
nginx: [alert] could not open error log file: open() "/var/log/nginx/error.log" failed (2: No such file or directory)
2020/08/24 12:35:16 [emerg] 6270#6270: mkdir() "/var/cache/nginx/client_body" failed (2: No such file or directory)
$ nginx -p . # I would expect the paths to point in my local directory
nginx: [alert] could not open error log file: open() "/var/log/nginx/error.log" failed (2: No such file or directory)
2020/08/24 12:38:16 [emerg] 12264#12264: open() "./conf/nginx.conf" failed (2: No such file or directory)
```

**Expected behavior**

The path `./conf/nginx.conf` is correctly changed, but `/var/log/nginx/error.log` should be `./logs/error.log`.

**Notify maintainers**
@thoughtpolice  @raskin @fpletz @globin 

**Metadata**
`nix-shell -p nix-info --run "nix-info -m"` result:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.03.2015.e7752db2fb6 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96191
