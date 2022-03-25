From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Binary cache opencv + gtk
Date: Fri, 25 Mar 2022 02:29:33 +0000
Message-ID: <165724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165724
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using the opencv library (which is as I understand the simpler way to play videos in python) we need to enable `enableGtk2 = true` for we get some errors when playing a video. Unfortunately, this library is not cached, so we need to compile it manually (which takes maybe 10mn). As I guess this library is quite popular, it would be cool to have a binary package for it.

### Steps To Reproduce
Steps to reproduce the behavior: start a nix shell with `shell.nix` being:
```
{ pkgs ? import <nixpkgs> {} }:
with pkgs;
pkgs.mkShell {
  buildInputs = [ (pkgs.python3.withPackages (ps: with ps; [numpy (opencv4.override { enableGtk2 = true; })])) ];
}
```
### Expected behavior

Everything should install quickly without build.

### Notify maintainers

@jonringer @mdaiter @basvandijk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165724
