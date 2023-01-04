From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: allow using mkDefault/mkForce with PHP buildEnv
Date: Wed, 04 Jan 2023 16:32:53 +0000
Message-ID: <209058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209058
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have assigned a custom build PHP to one option in another file I want to overwrite it, but that does not work
```
Definition values:
       - In `/Users/shyim/Code/platform/devenv.local.nix': <derivation php-with-extensions-8.1.13>
       - In `/Users/shyim/Code/platform/devenv.nix': <derivation php-with-extensions-8.1.13>
```
When I now add to the relevant one a lib.mkForce or the other one a lib.mkDefault:
```
           5|
            6|     languages.php.package = lib.mkForce pkgs.php.buildEnv {
             |                             ^
            7|         extensions = { all, enabled }: with all; enabled ++ [ amqp redis blackfire grpc xdebug ];

       error: attempt to call something which is not a function but a set

```
### Expected behavior
mkForce/mkLib does work with packages build with `buildEnv`

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@NixOS/php

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - channels(shyim): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209058
