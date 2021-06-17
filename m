From: "thyeun" <thyeun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error new installation with qtile
Date: Thu, 17 Jun 2021 14:43:12 +0000
Message-ID: <127225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127225
X-GitHub-Login: thyeun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the error as below

```
cannot build derivation '/nix/store/dp90xkys40nakl214jmx0ylmlqf1nzji-python3.7-cairocffi-1.2.0.drv': 1 dependencies couldn't be built
building '/nix/store/p5ip57nvp8vmfl4sdv6pbinkcv7a2iiy-runuser.pam.drv'...
cannot build derivation '/nix/store/csn1zcca2k9mycgciycmbfjzsq6jckn9-qtile-0.16.0.drv': 1 dependencies couldn't be built
copying path '/nix/store/g2yvq9b49y2cv1xz1ichv9jm3gdcs828-libpcap-1.10.0' to 'local'...
copying path '/nix/store/yqv4saggspw24f1kivgmhdwg20nzxa9q-libpciaccess-0.16' to 'local'...
copying path '/nix/store/lvaxbhybgv7l31hwcxc9v99br61xhlwc-libpng-apng-1.6.37' to 'local'...
copying path '/nix/store/4zbx7b3kk5q5pdzvc7vmmx8q6g5bip6l-libsamplerate-0.1.9' to 'local'...
copying path '/nix/store/ifxjpgw7k8xv277964gkj305jzfmyj48-libselinux-3.0' to 'local'...
copying path '/nix/store/9js2inf8b82yl2n6q1hs2yj2mkld93j7-libsodium-1.0.18' to 'local'...
copying path '/nix/store/6mnxliaf20k1yg9zm7a32w18552d4i47-libssh2-1.9.0' to 'local'...
cannot build derivation '/nix/store/93wcq5653cczcdz2ik9i1x7vqgwwvyv2-system-path.drv': 1 dependencies couldn't be built
building '/nix/store/q2cgx9jhp4za44vyzw4gms34wb6w66zq-unit-40-eno1.link.drv'...
cannot build derivation '/nix/store/saa0v6p9dqa88m1gx6mlll4v09kkmml3-xsession.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c0q220ar9ikiiqgai5pgbj58kl53gwc6-nixos-system-thyeun-21.05.961.1f91fd10406.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c0q220ar9ikiiqgai5pgbj58kl53gwc6-nixos-system-thyeun-21.05.961.1f91fd10406.drv' failed
```

setting on  `configuration.nix` as below

```
nixpkgs.overlays = [
                          (self: super: {
                              qtile = super.qtile.overrideAttrs(oldAttrs: {
                              pythonPath = oldAttrs.pythonPath ++ (with self.python37Packages; [
                              xcffib
  			      #cairocffi
    			      setuptools
                              setuptools-scm
			      dateutil
    			      dbus-python
    			      mpd2
    			      psutil
    			      pyxdg
 			      pygobject3
                            ]);
                          });
                        })];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127225
