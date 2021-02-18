From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caddy: import Error during parsing: File to import not found
Date: Thu, 18 Feb 2021 00:30:10 +0000
Message-ID: <113534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113534
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i try to import a config file, i get an error:

```
[root@atomic:~]# nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/46lw9nk6d072s8mr7ng8mkla46zbfrmv-caddy-config-adapted.json.drv
  /nix/store/wafrwbya0svld763lcw4lj6scvinl0xb-caddy-config.json.drv
  /nix/store/ydn9bskp918zdc14fygzim0i976yy0vb-unit-caddy.service.drv
  /nix/store/gdz7d9dpq867pc3qpbk2iqj8if481izd-system-units.drv
  /nix/store/m20jyx53lr14dbkc5r5spcw6dc2wdh27-etc.drv
  /nix/store/mbw9jz7n76wvr5fay72pz2y1wyw3llay-nixos-system-atomic-20.09.3152.08327493801.drv
building '/nix/store/46lw9nk6d072s8mr7ng8mkla46zbfrmv-caddy-config-adapted.json.drv'...
adapt: /nix/store/2d0l5sv1qzhdwr892852qhgq0fjawb2y-Caddyfile:35 - Error during parsing: File to import not found: /var/www/davidak/web/Caddyfile
builder for '/nix/store/46lw9nk6d072s8mr7ng8mkla46zbfrmv-caddy-config-adapted.json.drv' failed with exit code 1
cannot build derivation '/nix/store/wafrwbya0svld763lcw4lj6scvinl0xb-caddy-config.json.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ydn9bskp918zdc14fygzim0i976yy0vb-unit-caddy.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gdz7d9dpq867pc3qpbk2iqj8if481izd-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m20jyx53lr14dbkc5r5spcw6dc2wdh27-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mbw9jz7n76wvr5fay72pz2y1wyw3llay-nixos-system-atomic-20.09.3152.08327493801.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mbw9jz7n76wvr5fay72pz2y1wyw3llay-nixos-system-atomic-20.09.3152.08327493801.drv' failed
```

When i copy the exact same text in `services.caddy.config`, it does work.

The file does exist and i can read it, even with the caddy user!

```
[root@atomic:~]# sudo -u caddy cat /var/www/davidak/web/Caddyfile
www.davidak.de {
  redir https://davidak.de{uri}
}

davidak.de {
  file_server
  root * /var/www/davidak/web/
  encode gzip

  # Redirect old URLs
  redir /blog/wp-content/uploads/2010/12/Bildschirmfoto-2010-12-14-um-19.47.29-1024x640.png /images/celtx_auf_osx_wortspiele_polysemia.thumbnail.png permanent
  redir /blog/wp-content/uploads/2010/12/Bildschirmfoto-2010-12-14-um-19.47.29.png /images/celtx_auf_osx_wortspiele_polysemia.png permanent
  redir /fotos https://www.flickr.com/photos/davidak permanent
  redir /blog/feed /rss.xml permanent
...
}
```

So this seem to be a bug.

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@Br1ght0ne

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.3152.08327493801 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3152.08327493801, nixos-unstable-21.05pre269929.ff96a0fa563"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: caddy2
# a list of nixos modules affected by the problem
module: caddy
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113534
