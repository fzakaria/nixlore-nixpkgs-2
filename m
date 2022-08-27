From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty, discord and possibly more not rendering on x11 with dwm
Date: Sat, 27 Aug 2022 12:14:39 +0000
Message-ID: <188494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188494
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm on the latest [nixos-unstable](https://github.com/NixOS/nixpkgs/commit/b784c5ae63dd288375af1b4d37b8a27dd8061887) using lightdm with dwm on xserver. A couple of programs do not redraw/update except when I manually resize the window.

As far as I can tell, these include:
 - [Discord](https://github.com/NixOS/nixpkgs/tree/b784c5ae63dd288375af1b4d37b8a27dd8061887/pkgs/applications/networking/instant-messengers/discord)
 - [Kitty](https://github.com/NixOS/nixpkgs/tree/b784c5ae63dd288375af1b4d37b8a27dd8061887/pkgs/applications/terminal-emulators/kitty)
 - Alacritty
 - Kdenlive
 - Possibly more

All make heavy use of GL.

### Video
[clip.webm](https://user-images.githubusercontent.com/11145016/187030173-fa4dd4ca-eeae-409e-80cf-fc964b215416.webm)

### Expected behavior
Interaction with UI elements inside the window cause visible changes and render.

### Update
Problem seems not to occur with "modsetting" xserver video driver.

### Notify maintainers
 - kitty: @tex @rvolosatovs @Luflosi
 - dwm @viric @neonfuz
Although it's probably an underlying issue with packaging of xserver, opengl or some framework that kitty, discord and whatever else have in common.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.3, NixOS, 22.11 (Raccoon), 22.11.20220824.b784c5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(jan): `""`
 - channels(root): `"nixos, nixos_22_05-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Nevermind the channel, it's a flake installation. At first I thought it was a [kitty issue](https://github.com/kovidgoyal/kitty/issues/5418), but then I realized it happens with Discord, too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188494
