From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: symfony-cli prefers host's PHP binaries over binaries installed by Nix
Date: Fri, 28 Apr 2023 14:22:49 +0000
Message-ID: <228735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228735
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Given you have PHP installed on your host and one installed in your Nix shell + symfony-cli, eg. with these packages `[pkgs.php82 pkgs.symfony-cli]`, running `symfony serve` will always prefer PHP installed by host. This is not an issue with Nix per se but symfony-cli, but I suggest here that symfony-cli package should be patched so that this does not happen.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In Terminal 1
```
root@a8c5cfdd65aa:/# echo foo > index.php
root@a8c5cfdd65aa:/# which php
/usr/bin/php
root@a8c5cfdd65aa:/# php -v
PHP 8.1.2-1ubuntu2.11 (cli) (built: Feb 22 2023 22:56:18) (NTS)
Copyright (c) The PHP Group
Zend Engine v4.1.2, Copyright (c) Zend Technologies
    with Zend OPcache v8.1.2-1ubuntu2.11, Copyright (c), by Zend Technologies
root@a8c5cfdd65aa:/# nix repl
Welcome to Nix 2.13.3. Type :? for help.

nix-repl> :l <nixpkgs>

nix-repl> :u buildEnv {name="reproducer"; paths = [php82 symfony-cli];}

[nix-shell:/]# php -v
PHP 8.2.5 (cli) (built: Apr 11 2023 16:16:23) (NTS)
Copyright (c) The PHP Group
Zend Engine v4.2.5, Copyright (c) Zend Technologies
    with Zend OPcache v8.2.5, Copyright (c), by Zend Technologies

[nix-shell:/]# which php
/nix/store/sw4nmv0c60wqd0hrksj2vm2l1384lya8-reproducer/bin/php
[nix-shell:/]# symfony serve

 [OK] Web server listening
      http://127.0.0.1:8000
```
2. In terminal 2
```
root@a8c5cfdd65aa:/# curl --head localhost:8000
HTTP/1.1 200 OK
Content-Type: text/html; charset=UTF-8
Date: Fri, 28 Apr 2023 14:15:51 GMT
Host: localhost:8000
X-Powered-By: PHP/8.1.2-1ubuntu2.11
```
### Expected behavior
Curl statement should return PHP/8.2.5, as that's the one installed by Nix. Not 8.1.2.

### Additional context
Current workaround is replacing symfony-cli with
```nix
(pkgs.symfony-cli.overrideAttrs (finalAttrs: previousAttrs: {
    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [ pkgs.makeWrapper ];
    # gotta convince symfony-cli to use php binary installed in this project and not system php
    postInstall = "wrapProgram $out/bin/symfony-cli --set PATH ${php}/bin";
}))
```
which strips out everything $PATH except ${php}/bin

### Notify maintainers

@drupol

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.26-orbstack-00155-g7f01e11590de, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/d6yq7lszskxlpx9ijw56l50sgncbn852-source
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228735
