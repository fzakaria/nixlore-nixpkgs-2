From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] python3Packages: fix a bunch of broken packages
Date: Tue, 02 Jun 2020 22:21:08 +0000
Message-ID: <89376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89376
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixes builds

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
https://github.com/NixOS/nixpkgs/pull/89376
4 packages failed to build:
python27Packages.zope_i18n python37Packages.rl-coach python37Packages.zope_i18n python38Packages.zope_i18n

102 packages built:
buildbot buildbot-full buildbot-ui certbot cura devpi-client devpi-server gitAndTools.bump2version mailman octoprint python27Packages.celery python27Packages.clickclick python27Packages.connexion python27Packages.flower python27Packages.zope-hookable python27Packages.zope_component python27Packages.zope_configuration python27Packages.zope_i18nmessageid python27Packages.zope_lifecycleevent python27Packages.zope_size python37Packages.celery python37Packages.clickclick python37Packages.connexion python37Packages.cornice python37Packages.django-raster python37Packages.django-simple-captcha python37Packages.djmail python37Packages.flower python37Packages.mailman python37Packages.mailman-hyperkitty python37Packages.minio python37Packages.praw python37Packages.prawcore python37Packages.pyjade python37Packages.pyramid python37Packages.pyramid_beaker python37Packages.pyramid_chameleon python37Packages.pyramid_exclog python37Packages.pyramid_hawkauth python37Packages.pyramid_jinja2 python37Packages.pyramid_mako python37Packages.pyramid_multiauth python37Packages.scrapy python37Packages.sentry-sdk python37Packages.sopel python37Packages.stups-cli-support python37Packages.stups-fullstop python37Packages.stups-pierone python37Packages.stups-zign python37Packages.testfixtures python37Packages.zope-hookable python37Packages.zope_component python37Packages.zope_configuration python37Packages.zope_i18nmessageid python37Packages.zope_lifecycleevent python37Packages.zope_size python38Packages.buildbot python38Packages.buildbot-full python38Packages.buildbot-ui python38Packages.celery python38Packages.clickclick python38Packages.cornice python38Packages.django-raster python38Packages.django-simple-captcha python38Packages.djmail python38Packages.flower python38Packages.mailman python38Packages.mailman-hyperkitty python38Packages.minio python38Packages.praw python38Packages.prawcore python38Packages.pyjade python38Packages.pyramid python38Packages.pyramid_beaker python38Packages.pyramid_chameleon python38Packages.pyramid_exclog python38Packages.pyramid_hawkauth python38Packages.pyramid_jinja2 python38Packages.pyramid_mako python38Packages.pyramid_multiauth python38Packages.scrapy python38Packages.sopel python38Packages.stups-cli-support python38Packages.stups-fullstop python38Packages.stups-pierone python38Packages.stups-zign python38Packages.testfixtures python38Packages.zope-hookable python38Packages.zope_component python38Packages.zope_configuration python38Packages.zope_i18nmessageid python38Packages.zope_lifecycleevent python38Packages.zope_size sourcehut.buildsrht sourcehut.dispatchsrht sourcehut.gitsrht sourcehut.hgsrht sourcehut.listssrht sourcehut.mansrht sourcehut.metasrht sourcehut.pastesrht sourcehut.todosrht
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89376
base-commit: 71adcb757b1a955fdbecdd2e39f827d70d660fcf
