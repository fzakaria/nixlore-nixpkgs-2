From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wordpress: DB_PASSWORD not always set
Date: Sun, 15 Jan 2023 12:13:26 +0000
Message-ID: <210893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210893
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Some wordpress applications, [civicrm](https://civicrm.com/), assume this variable is present, even if they do not use it. I am unclear if this is undefined behaviour or a convention, but I have had to set `define( 'DB_PASSWORD', null );` to get wordpress to not crash after activating the plugin. Could we use `null` or `""` as the fallback, instead of leaving it undefined?

### Steps To Reproduce

Steps to reproduce the behavior:
```nix
{pkgs, ...}: {
  services.wordpress.sites.localhost = {
    extraConfig = ''
      define( 'DB_PASSWORD', null );
    '';
    plugins = [pkgs.wordpressPackages.plugins.civicrm];
  };
}
```

### Notify maintainers

@onny 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 23.05 (Stoat), 23.05.20230110.c07552f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - channels(Colin Arnott): `"nixos-22.05-22.05"`
 - channels(colin): `""`
 - nixpkgs: `/nix/store/d81qdgaz0v760w7bdai42hb84p0dzzlr-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210893
