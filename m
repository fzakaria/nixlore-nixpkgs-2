From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Krusader is broken in 20.09
Date: Fri, 06 Nov 2020 19:39:03 +0000
Message-ID: <103033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103033
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output of `nix run -f https://github.com/NixOS/nixpkgs/archive/d105075a1fd870b1d1617a6008cb38b443e65433.tar.gz krusader -c krusader`

( d105075a1fd870b1d1617a6008cb38b443e65433 )
```
QCoreApplication::applicationDirPath: Please instantiate the QApplication object first
18:11:43.958-info qt.qpa.plugin unknown@0 # Could not load the Qt platform plugin "xcb" in "" even though it was found.
18:11:43.958-fatal default unknown@0 # This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

Aborted (core dumped)
```
It works on the current master though: `nix run -f https://github.com/NixOS/nixpkgs/archive/8fb56a487fe57e420209d9f37a085fcc89a5d108.tar.gz krusader -c krusader`

( 8fb56a487fe57e420209d9f37a085fcc89a5d108 )

I noticed loads of issues in nixpkgs for the same error message... one of them said to upgrade to qt 5.14 and I can confirm that master uses qt 5.14 and 20.09 uses 5.12 so maybe the qt upgrade just needs to be backported to 20.09 ?

**Notify maintainers**

@svanderburg @turion

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.73, NixOS, 20.09.1599.d105075a1fd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1599.d105075a1fd"`
 - channels(mauricio): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103033
