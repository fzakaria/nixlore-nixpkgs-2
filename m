From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.11.1
Date: Sun, 24 Jul 2022 18:29:44 +0000
Message-ID: <148646.c1193370681@nixpkgs.nixlore.dev>
In-Reply-To: <148646@nixpkgs.nixlore.dev>
References: <148646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148646#issuecomment-1193370681
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was interested in running ImHex, I rebased this pull request on the latest main:
* https://github.com/NixOS/nixpkgs/commit/3191581c84c89915f65d08ffed8f859b48b7fc06

I was able to run the program successfully, but when I tried to open a file, I got a crash before the dialog displayed:
```
(imhex:340898): GLib-GIO-ERROR **: 13:57:52.857: No GSettings schemas are installed on the system
```

I tried to fix this issue using `wrapGAppsHook` and `gobject-introspection`, but I was unsuccessful (getting the same crash behavior with the same error message):
* https://github.com/NixOS/nixpkgs/commit/6a798f6d60cfb69103844e01ac8d2f9c02fbf5d1

However, I was able to proceed by setting `XDG_DATA_DIR` before running:
```
❯ export XDG_DATA_DIRS=/nix/store/arysd09ka49dpdai09b83ndkqnilgnyh-gsettings-desktop-schemas-42.0/share/gsettings-schemas/gsettings-desktop-schemas-42.0:/nix/store/jws83dlza8fl5w9mvk5zjaj7mmcknaa3-gtk+3-3.24.34/share/gsettings-schemas/gtk+3-3.24.34
❯ ./result/bin/imhex
[INFO]  Welcome to ImHex!
```

After that I could open the file dialog successfully.

I used `nix repl` to figure out what paths I needed to set:
```
pkgs = legacyPackages.x86_64-linux;
schema-path = pkg: "${pkg}/share/gsettings-schemas/${pkg.name}";

output = lib.makeLibraryPath [
  (schema-path pkgs.gsettings-desktop-schemas)
  (schema-path pkgs.gtk3-x11)
];
```

I thought only `gsettings-desktop-schemas` was required, but you'll also need `org.gtk.Settings.FileChooser` (which I took from `gtk3-x11`):
```
(imhex:373180): GLib-GIO-ERROR **: 14:06:07.614: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```

Hope this is helpful. Please let me know if you're aware of how to configure `wrapGappsHook` and `gobject-introspection` for this package, I always get stuck here.
