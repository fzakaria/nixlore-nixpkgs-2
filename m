From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Helix package does not include any clipboard library by default
Date: Sun, 03 Sep 2023 05:26:32 +0000
Message-ID: <253049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253049
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A key feature of Helix editor is to yank the text input to clipboard. This feature, however does not work by default, and users have to include a clipboard library in their configuration. In my case, I use `wl-clipboard`, but I believe X11 equivalent `xsel/xclip` should also work just fine.

The solution is to include either of `wl-clipboard` or `xsel/xclip` as `buildInput`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a text file in Helix
2. Try to yank a line
3. Clipboard won't yank to system clipboard

### Expected behavior
Text should be yanked to either of the three clipboards

### Screenshots
Not applicable

### Additional context
Not applicable

### Notify maintainers
@danth
@zowoq 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05.3085.2ab91c8d65c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253049
