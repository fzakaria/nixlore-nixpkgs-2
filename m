From: "dxops" <dxops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP_INI_SCAN_DIR env variable ignored by php binary
Date: Thu, 14 Jan 2021 17:04:15 +0000
Message-ID: <109383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109383
X-GitHub-Login: dxops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/commit/82cd2fbbf470b0b53005737e8fd833a77cf2f38c it's not possible to use PHP_INI_SCAN_DIR variable to pass additional php configuration. That breaks https://github.com/symfony/cli https://symfony.com/doc/current/setup/symfony_server.html#overriding-php-config-options-per-project tools also.

**To Reproduce**
Steps to reproduce the behavior:
1 . Install php74
2. `php -i | grep scan`

```
Scan this dir for additional .ini files => /nix/store/1khli85mg6g0mrl66fnpy6wlm90m8qsh-php-with-extensions-7.4.12/lib
PHP_INI_SCAN_DIR => /nix/store/1khli85mg6g0mrl66fnpy6wlm90m8qsh-php-with-extensions-7.4.12/lib
$_SERVER['PHP_INI_SCAN_DIR'] => /nix/store/1khli85mg6g0mrl66fnpy6wlm90m8qsh-php-with-extensions-7.4.12/lib
$_ENV['PHP_INI_SCAN_DIR'] => /nix/store/1khli85mg6g0mrl66fnpy6wlm90m8qsh-php-with-extensions-7.4.12/lib
```

3. `echo 'memory_limit = -1' > /tmp/php.ini`
4. `env PHP_INI_SCAN_DIR=/tmp php -i | grep -i scan`

```
Scan this dir for additional .ini files => /nix/store/1khli85mg6g0mrl66fnpy6wlm90m8qsh-php-with-extensions-7.4.12/lib
PHP_INI_SCAN_DIR => /nix/store/1khli85mg6g0mrl66fnpy6wlm90m8qsh-php-with-extensions-7.4.12/lib
$_SERVER['PHP_INI_SCAN_DIR'] => /nix/store/1khli85mg6g0mrl66fnpy6wlm90m8qsh-php-with-extensions-7.4.12/lib
$_ENV['PHP_INI_SCAN_DIR'] => /nix/store/1khli85mg6g0mrl66fnpy6wlm90m8qsh-php-with-extensions-7.4.12/lib
```

**Expected behavior**
`env PHP_INI_SCAN_DIR=/tmp php -i | grep -i scan`

```
Scan this dir for additional .ini files => /tmp
PHP_INI_SCAN_DIR => /tmp
$_SERVER['PHP_INI_SCAN_DIR'] => /tmp
$_ENV['PHP_INI_SCAN_DIR'] => /tmp
```

**Notify maintainers**
@globin @etu @ma27

**Metadata**
```
 nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev
copying path '/nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2577.808b5dd5cbb (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2577.808b5dd5cbb, nixos-legacy-20.03.3324.929768261a3, nixos-unstable-21.03pre262347.257cbbcd3ab"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109383
