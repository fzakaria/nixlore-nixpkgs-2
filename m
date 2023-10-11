From: "robertosw" <robertosw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TeamViewer package missing systemd service
Date: Wed, 11 Oct 2023 08:19:41 +0000
Message-ID: <260390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260390
X-GitHub-Login: robertosw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the current teamviewer package from nixpkgs ( v15.38.3 both in stable and unstable )
2. Start, will result in this error in TeamViewer UI:
  translated: "TeamViewer Daemon not running. As root, start with `teamviewer --daemon start`
  ![image](https://github.com/NixOS/nixpkgs/assets/47303535/a7f5f8fd-ab5b-4a1a-a54d-fad3e1a884c7)
4. `$ sudo teamviewer --daemon start`
```console
systemctl start teamviewerd.service
Failed to start teamviewerd.service: Unit teamviewerd.service not found.
```
5. Running `find ./  | grep .service` in `/nix/store/byig1ak6qwjzrvi3ll9y0rjfzhy521qg-teamviewer-15.38.3/share/teamviewer` results in
```console
./tv_bin/script/com.teamviewer.TeamViewer.Desktop.service
./tv_bin/script/com.teamviewer.TeamViewer.service
```

### Possible Fix
1. Download `x86-64bit` under `Other Systems (not officially supported)` from https://www.teamviewer.com/de/download/linux/ and unpack the tar.xz
2. running `find ./ | grep .service` in `~/Downloads/teamviewer`:
```console
./tv_bin/script/com.teamviewer.TeamViewer.Desktop.service
./tv_bin/script/com.teamviewer.TeamViewer.service
./tv_bin/script/teamviewerd.service
```
3. I dont know how NixPkgs work, so maybe just add this `teamviewerd.service` file?

### Note
The version I downloaded is 15.46.5 and NOT the .deb file. Maybe the service was simply missing in v15.38.3 (which is in the nix store) or the .deb file is missing the systemd service and the tar.xz has this included

### Notify maintainers
@jagajaga 
@jraygauthier
@gador 


### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.4112.5a237aecb572`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260390
