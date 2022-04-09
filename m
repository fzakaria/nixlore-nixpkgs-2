From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Terminal unable to open custom URI scheme links
Date: Sat, 09 Apr 2022 09:45:25 +0000
Message-ID: <167976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167976
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I want to handle `editor://` URIs as used by various PHP tools. However, when I click an OSC-8 link in GNOME Terminal, I get an error message: “The specified location is not supported.”

### Steps To Reproduce
Steps to reproduce the behavior:

1. Set up the following desktop file:

```sh
mkdir -p ~/.local/share/applications
echo "[Desktop Entry]
Name=Open Foo link
Exec=xterm -e sh -c 'echo $@; sleep 10m' sh %U
Terminal=false
NoDisplay=true
Type=Application
MimeType=x-scheme-handler/foo;" > ~/.local/share/applications/openfoo.desktop
```
2. Make sure to add `x-scheme-handler/foo=openfoo.desktop` to `[Default Applications]` section of `~/.config/mimeapps.list`
3. Run `printf '\e]8;;foo://example.com\e\\This is a link\e]8;;\e\\\n'` in the Terminal
4. Click on the produced link

I get an error message “The specified location is not supported.”

### Screenshots
![image](https://user-images.githubusercontent.com/705123/162565515-ea0baf54-38c9-4e72-8710-6aec70871740.png)

### Expected behavior
`xterm` should start.

### Additional context

- I am using GNOME Shell (Xorg session) on unstable (b6966d911da89e5a7301aaef8b4f0a44c77e103c) and fish shell.
- The link does work if I run it using `gio open foo://example.com` in the Terminal
- The error message seems to come from [gvfs](https://gitlab.gnome.org/GNOME/gvfs/-/blob/9203fad575515fba715fcfc0cc8b08d01ef11737/daemon/mount.c#L832).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167976
