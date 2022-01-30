From: "engblom" <engblom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alsamixer broken in nixos-unstable
Date: Sun, 30 Jan 2022 20:01:41 +0000
Message-ID: <157442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157442
X-GitHub-Login: engblom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alsamixer is broken after recent changes to nixos-unstable:


```console
$ alsamixer 
ALSA lib control.c:1464:(snd_ctl_open_conf) Unknown field libs
cannot open mixer: Invalid argument
```


```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/fwjba5s3bxmm68m19rks3gv5fajz6d37-bash-interactive-5.1-p12-dev
copying path '/nix/store/fwjba5s3bxmm68m19rks3gv5fajz6d37-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre349657.5bb20f9dc70"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157442
