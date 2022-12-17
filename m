From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wordpress: sites.<name>.database.passwordFile issues
Date: Sat, 17 Dec 2022 14:05:36 +0000
Message-ID: <206540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206540
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
as a non-php developer, it is entirely possible I am doing something wrong, but `services.wordpress.sites.<name>.database.passwordFile`'s use of `file_get_contents` is not playing nicely with something

https://github.com/NixOS/nixpkgs/blob/757b82211463dd5ba1475b6851d3731dfe14d377/nixos/modules/services/web-apps/wordpress.nix#L46

### Steps To Reproduce
Steps to reproduce the behavior:
1. setup either
```nix
{
  services.wordpress.sites.localhost = {
    database = {
      createLocally = false;
      passwordFile = "/run/keys/wordpress-localhost-dbpassword";
    };
  };
  users.users.wordpress.extraGroups = ["keys"];
}
```
or
```nix
{
  services.wordpress.sites.localhost = {
    extraConfig = ''
      define('DB_PASSWORD', file_get_contents('/run/keys/wordpress-localhost-dbpassword'));
    '';
  };
  users.users.wordpress.extraGroups = ["keys"];
}
```
### Actual behavior
no value is defined as `DB_PASSWORD` and database connections are made in no password mode; both of the following work as expected:
```nix
{
  services.wordpress.sites.localhost = {
    extraConfig = ''
      define('DB_PASSWORD', 'password');
    '';
  };
}
```
```nix
{
  services.wordpress.sites.localhost = {
    extraConfig = ''
      require_once('${pkgs.writeText "password.php" ''
        <?php
          define('DB_PASSWORD', file_get_contents('/run/keys/wordpress-localhost-dbpassword'));
        ?>
      ''}');
    '';
  };
  users.users.wordpress.extraGroups = ["keys"];
}
```
### Notify maintainers
@basvandijk @onny @aanderse

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 23.05 (Stoat), 23.05.20221213.1710ed1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - channels(Colin Arnott): `"nixos-22.05-22.05"`
 - channels(colin): `""`
 - nixpkgs: `/nix/store/dd636dqmf0s78wnv83rssk6qbj6jan1f-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206540
