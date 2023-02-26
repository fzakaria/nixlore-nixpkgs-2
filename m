From: "vrinek" <vrinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logseq fails to open external links
Date: Sun, 26 Feb 2023 16:47:16 +0000
Message-ID: <218471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218471
X-GitHub-Login: vrinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I click on an HTTP/HTTPS link, instead of it opening in my default browser, nothing happens.

### Steps To Reproduce

1. install Logseq
   - picking either faab5d47a896ef3c40fa678588607b107cac0dc5 or 7db6808335f5307f94f0f49d73669e565f526f46 should work to reproduce the issue
   - eg `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/7db6808335f5307f94f0f49d73669e565f526f46.tar.gz -p logseq`
3. run it
   - preferably from a terminal to be able to inspect the logs
5. click on an HTTP/HTTPS link
   - if you've never used Logseq before, the demo graph it presents on first run contains a few sample links

### Expected behavior

The line `new-window https://chrismcveigh.com/cm/welcome.html` is printed in the terminal where logseq is running from, but the URL is not opened on Firefox.

### Screenshots

_no applicable screenshots_

### Additional context

Logseq from 63f96b8e028fa93e63722a41e13d8d35b059a388 behaves fine, opening links on Firefox as it should.

I am on Gnome 43.2, Wayland.

```
❯ xdg-mime query default x-scheme-handler/http
firefox.desktop

❯ xdg-mime query default x-scheme-handler/https
firefox.desktop
```

`xdg-open https://chrismcveigh.com/cm/welcome.html` works fine from my terminal (Alacritty).

Initially I started the conversation on Logseq's repo, https://github.com/logseq/logseq/issues/8662. After some testing I noticed that this bug appears on a commit that repackages Logseq without bumping the version number. I assume this is a packaging issue, thus I moved the discussion here.

### Notify maintainers

@weihua-lu 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 22.11 (Raccoon), 22.11.2643.0cf4274b5d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, unstable"`
 - channels(vrnk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218471
