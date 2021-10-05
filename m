From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wallabag longDescription confusing and incomplete
Date: Tue, 05 Oct 2021 13:24:33 +0000
Message-ID: <140616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140616
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. read the longDescription
`wallabag is a self hostable application for saving web pages. Point the environment variable $WALLABAG_DATA to a data directory that contains the folder `app/config` which must be a clone of wallabag's configuration files with your customized `parameters.yml`. These need to be updated every package upgrade. After a package upgrade, empty the `var/cache` folder. `
2. assume that $WALLABAD_DATA should only contain app/config
3. try to use wallabag
4. see that it fails due to missing migrations

### Expected behavior
actually the full content of app is necessary, in particular app/DoctrineMigrations at least to setup using Postgresql.
Furthermore it would be nice to note that for the console to work --env=prod is necessary.

I don't now whether a wiki article or something else would be appropriate to address this.
If I come around to it I plan to clean up my personal module and try to upstream it, for now see here
https://git.tissot.de/benneti/nixos/src/branch/master/profiles/server/wallabag/default.nix .


### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@schneefux 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.6, NixOS, 21.05.20211005.aff647e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210830_50a3586`
 - nixpkgs: `/nix/store/cgrd7xq4aw0pc4mx5ccvaw4a3379zcax-source`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140616
