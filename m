From: "chpio" <chpio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toggldesktop missing qt platform plugin xcb
Date: Fri, 02 Oct 2020 17:53:04 +0000
Message-ID: <97659.c702873178@nixpkgs.nixlore.dev>
In-Reply-To: <97659@nixpkgs.nixlore.dev>
References: <97659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97659#issuecomment-702873178
X-GitHub-Login: chpio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: seem to work now.

---

getting the same error for *picard*:
```
$ QT_DEBUG_PLUGINS=1 picard

[...]

In /nix/store/44c67yi9hwrl6if4szkgd37s2wi0n0vy-qtbase-5.15.0-bin/lib/qt-5.15.0/plugins/platforms/libqxcb.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
"The plugin '/nix/store/44c67yi9hwrl6if4szkgd37s2wi0n0vy-qtbase-5.15.0-bin/lib/qt-5.15.0/plugins/platforms/libqxcb.so' uses incompatible Qt library. (5.15.0) [release]" 
         not a plugin
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/bin/platforms" ...
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
```
edit: but im using unstable nixpkgs/nixos:
```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.14, NixOS, 21.03pre246543.24c9b05ac53 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre246543.24c9b05ac53"`
 - channels(thomas): `"nixpkgs-21.03pre246624.cfed29bfcb2"`
 - nixpkgs: `/home/thomas/.nix-defexpr/channels/nixpkgs`
```
