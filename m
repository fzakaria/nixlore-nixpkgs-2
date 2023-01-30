From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue running package: webtorrent_desktop
Date: Mon, 30 Jan 2023 18:10:50 +0000
Message-ID: <213616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213616
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Package details
Name: webtorrent-desktop
Version: 0.21.0
Source: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/video/webtorrent_desktop/default.nix

## Issue description
After installing when I try to run it from the command line I get the following error and the application doesn't launch:
```
~ WebTorrent                                                                                                                                                                               
Fontconfig warning: "/usr/share/fontconfig/conf.avail/05-reset-dirs-sample.conf", line 6: unknown element "reset-dirs"
Missing config file: Creating new one
init: 1441.211ms
[2:0130/235841.100493:FATAL:gpu_data_manager_impl_private.cc(894)] The display compositor is frequently crashing. Goodbye.
Cannot upload crash dump: cannot exec /usr/bin/wget
Failed to get crash dump id.
Report Id: 
Cannot upload crash dump: cannot exec /usr/bin/wget
Failed to get crash dump id.
Report Id:
```
The desktop/launcher icon isn't showing up as well.

## Steps to reproduce
Install the package and try to open it from the terminal/launcher, executable: `WebTorrent`. In my case:
```nix
users.users.sogreatandpowerful = {
  ...
  packages = with pkgs; [
    ...
    webtorrent_desktop
    ...
  ];
};
```


## Technical details
#### Output of `nix-shell -p nix-info --run "nix-info -m`:
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux
copying path '/nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7-xanmod1, NixOS, 23.05 (Stoat), 23.05pre447289.9b97ad7b433`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(sogreatandpowerful): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213616
