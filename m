From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wordpress: webroot consistent absolute path
Date: Sun, 15 Jan 2023 12:21:19 +0000
Message-ID: <210895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210895
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some wordpress applications, [civicrm](https://civicrm.com/), assume their location in the filesystem never changes and write out their full path to disk. Further, it only comes up when your derivations change, so it will actually work for a while. Unfortunately, this is beyond undefined wordpress behaviour, so the correct answer is chasing down upstream developers, but I doubt we can convince the whole wordpress community to change their ways. As such, I wanted to investigate ways that we can have the wordpress directory symlinked out of `/nix/store/` such that to php, nginx, etc. it looks to live in, say `/srv/wordpress/example.com`?


### Steps To Reproduce
Steps to reproduce the behavior:
```nix
{pkgs, ...}: let
  domain = "localhost";
in {
  services.wordpress.sites.${domain}.plugins = [pkgs.wordpressPackages.plugins.civicrm];
  system.activationScripts.civicrm = let
    inherit (config.services.nginx.virtualHosts.localhost) root;
    inherit (config.services.wordpress.sites.localhost) uploadsDir;
  in ''
    if [ -d ${uploadsDir}/civicrm ]
    then
      ${pkgs.gnused}/bin/sed -i 's#/nix/store/[a-z0-9]*-wordpress-${domain}-[0-9.]*/share/wordpress#${root}
#g' $(find ${uploadsDir}/civicrm -type f)
    fi
  '';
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
GitHub: https://github.com/NixOS/nixpkgs/issues/210895
