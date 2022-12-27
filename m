From: "silasdavis" <silasdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Font rendering issue on Brave/Chromium on nixos unstable
Date: Tue, 27 Dec 2022 15:56:59 +0000
Message-ID: <207984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207984
X-GitHub-Login: silasdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The fonts on Brave/Chromium (and some other, I presume, GTK apps) 'look bad'. They are blurry since an update in the last few weeks, whereas before they were not.

The contrast can be seen comparing between Brave and Firefox. Brave use to have the same sharpness of text.

I'm guessing this has something to do with anti-aliasing (sub-pixel rendering?). I am on a 4K laptop screen.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use nixpkgs-unstable at revision `b139e44d78c36c69bcbb825b20dbfa51e7738347`

2. With Brave installed from `/nix/store/nddh0x2ahy0qlq5zdqnag7r7lf0yym1n-brave-1.46.133.drv`

3. and Firefox from `/nix/store/2dyh7yf53dg9hcgiv873sv2sz7ywmnkq-firefox-108.0.1.drv`

Then on my intel graphics based system compare a github issue page, for example. The fonts used for menus in the chrome and toolbar are particularly bad.

### Expected behavior
Fonts look nice and sharp, like they did before

### Screenshots.

Firefox on left, Brave on right (note: Firefox looks even sharper than in the image without the PNG compression)

![image](https://user-images.githubusercontent.com/99715/209689496-4c41d04d-07bd-4d63-9c27-ba87f58aa630.png)

### Additional Context

Semi-relevant looking: https://www.reddit.com/r/NixOS/comments/z9op73/any_idea_why_switching_to_nixos_2211_breaks/

Though the machine I am running (note: I am on unstable as above, but state version 22.05)

### Notify maintainers

To Brave maintainers:

@uskudnik 
@JeffLabonte 

Apologies for disturbing you, since I'm fairly sure there is an issue usptream here since I see bad font rendering elsewhere (for instance, in intellij). Perhaps you can direct me elsewhere if needed (GTK something?)

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.1, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(silas): `""`
 - channels(root): `"home-manager-21.11.tar.gz, nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207984
