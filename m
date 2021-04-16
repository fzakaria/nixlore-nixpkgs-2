From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocenaudio: hash mismatch in fixed-output derivation
Date: Fri, 16 Apr 2021 22:21:12 +0000
Message-ID: <119667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119667
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
[davidak@gaming:~]$ nix run -f channel:nixos-unstable ocenaudio
hash mismatch in fixed-output derivation '/nix/store/d0cyns30b3hjpm12ajsdvil3c8n04yxz-ocenaudio_debian9_64.deb?version=3.10.2':
  wanted: sha256:02jc9jbslin90jc7hk2n72cf1qjh99ad7n3pnllizp9z6zzklsls
  got:    sha256:1lxk42v35b535qknf59yyalillvnib802sgir89zzwhn73cd6cc1
cannot build derivation '/nix/store/75m6qql58l3x70zslrhbi7059ylfwvg3-ocenaudio-3.10.2.drv': 1 dependencies couldn't be built
[0 built (1 failed), 16.7 MiB DL]
error: build of '/nix/store/75m6qql58l3x70zslrhbi7059ylfwvg3-ocenaudio-3.10.2.drv' failed
```

same with previous versions

nixpkgs at 36de795b6c0c1a552afbce048caaa6486540b075

```
[davidak@gaming:~/code/nixpkgs]$ nix run -f . ocenaudio
hash mismatch in fixed-output derivation '/nix/store/n9bgd36hkhnvi5gnyk1q0jdhq46s3ia5-ocenaudio_debian9_64.deb?version=3.9.6':
  wanted: sha256:07r49133kk99ya4grwby3admy892mkk9cfxz3wh0v81aznhpw4jg
  got:    sha256:1lxk42v35b535qknf59yyalillvnib802sgir89zzwhn73cd6cc1
cannot build derivation '/nix/store/5dsz9i1rqqkpy98yfl3phsbxip9d5xpf-ocenaudio-3.9.6.drv': 1 dependencies couldn't be built
[0 built (1 failed), 259 copied (1131.7 MiB), 259.4 MiB DL]
error: build of '/nix/store/5dsz9i1rqqkpy98yfl3phsbxip9d5xpf-ocenaudio-3.9.6.drv' failed
```

nixpkgs at c5b04da595a52e5c41a5e0dc7cb94dacd538900d

```
[davidak@gaming:~/code/nixpkgs]$ nix run -f . ocenaudio
hash mismatch in fixed-output derivation '/nix/store/510hxapyzs8bz3nrmg7ah7q60pn40b00-ocenaudio_debian9_64.deb?version=3.9.5':
  wanted: sha256:13hvdfydlgp2qf49ddhdzghz5jkyx1rhnsj8sf8khfxf9k8phkjd
  got:    sha256:1lxk42v35b535qknf59yyalillvnib802sgir89zzwhn73cd6cc1
cannot build derivation '/nix/store/pg37glfxk1ykhhw0155vscy1jbvhm6j6-ocenaudio-3.9.5.drv': 1 dependencies couldn't be built
[0 built (1 failed), 246 copied (737.0 MiB), 156.6 MiB DL]
error: build of '/nix/store/pg37glfxk1ykhhw0155vscy1jbvhm6j6-ocenaudio-3.9.5.drv' failed
```

nixpkgs at 00d8c11a5702868c0cf80ffc97cc896070bd3538

```
[davidak@gaming:~/code/nixpkgs]$ nix run -f . ocenaudio
hash mismatch in fixed-output derivation '/nix/store/w4xi1sqxzxz5d0slj2p73bg3vii7pxq3-ocenaudio_debian9_64.deb?version=3.9.2':
  wanted: sha256:1fvpba3dnzb7sm6gp0znbrima02ckfiy2zwb66x1gr05y9a56inv
  got:    sha256:1lxk42v35b535qknf59yyalillvnib802sgir89zzwhn73cd6cc1
cannot build derivation '/nix/store/wmqfacpm0v8lharkp5z1xrk7f2b9vf0b-ocenaudio-3.9.2.drv': 1 dependencies couldn't be built
[0 built (1 failed), 269 copied (1219.8 MiB), 280.3 MiB DL]
error: build of '/nix/store/wmqfacpm0v8lharkp5z1xrk7f2b9vf0b-ocenaudio-3.9.2.drv' failed
```


their download url seems not stable. i got the same file (hash) every time

the latest version is 3.10.5. an update should fix it. but stable url would still be good

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@onny

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05pre282669.e019872af81 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-21.05pre282669.e019872af81, nixos-hardware, nixos-unstable-21.05pre282669.e019872af81"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ocenaudio
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119667
