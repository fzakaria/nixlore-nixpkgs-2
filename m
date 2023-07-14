From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: fails to find libGLESv2.so.2, which causes gpu acceleration to be disabled
Date: Fri, 14 Jul 2023 01:45:07 +0000
Message-ID: <243372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243372
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've been trying to see why vscode had rather laggy scrolling and high cpu usage when scrolling on wayland with `NIXOS_OZONE_WL` set to 1, and upon discovering `code --verbose` and `code --status` , I saw that the libGLESv2.so.2 library isn't found by it, causing the app to fall back to software rendering. Disabling the env variable and starting vscode like that shows that on xwayland it does start up with gpu acceleration.

Doing the same thing described [here](https://github.com/NixOS/nixpkgs/issues/158947#issuecomment-1575106532), VScode does start with GPU acceleration working. and no longer complains about the libGLESv2.so.2 library

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start VScode with `NIXOS_OZONE_WL=1` set and with the `--verbose` flag, so it starts with wayland support and outputs details about the startup and other  stuff
2. Notice how it complains about the libGLESv2.so.2 library.
3. Run `code --status` to see check that it's indeed using software rendering.

### Expected behavior
The library is found, there are no complaints, and GPU acceleration is enabled. 

### Additional context
I am on an Intel laptop.

### Notify maintainers
@eadwu  @Synthetica9 @maxeaubrey @bobby285271 @Enzime 
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.11, NixOS, 23.11 (Tapir), 23.11.20230706.3c74875`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243372
