From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gjs: 1.64.2 -> 1.64.3
Date: Wed, 10 Jun 2020 20:17:53 +0000
Message-ID: <89955.c642234820@nixpkgs.nixlore.dev>
In-Reply-To: <89955@nixpkgs.nixlore.dev>
References: <89955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89955#issuecomment-642234820
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only recall looking into the package tests, not installed tests. Maybe I forgot about them.

Looking at the source code, I would guess this is the offending line (why no stack trace :scream_cat:):

https://gitlab.gnome.org/GNOME/gjs/-/blob/b4fb680928301d9bb23089508d0f1fd7b65d7571/modules/core/overrides/Gio.js#L553

`source` is defined in https://gitlab.gnome.org/GNOME/gjs/-/blob/b4fb680928301d9bb23089508d0f1fd7b65d7571/modules/core/overrides/Gio.js#L550

And `Gio.SettingsSchemaSource.get_default` can be `null` when there are no schemas installed https://lazka.github.io/pgi-docs/Gio-2.0/structs/SettingsSchemaSource.html#Gio.SettingsSchemaSource.get_default

Maybe something like the following would work:

```patch
--- a/pkgs/development/libraries/gjs/default.nix
+++ b/pkgs/development/libraries/gjs/default.nix
@@ -96,6 +96,7 @@ in stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapProgram "$installedTests/libexec/gjs/installed-tests/minijasmine" \
+      --prefix XDG_DATA_DIRS : "${glib.getSchemaPath gtk3.out}/../.." \
       --prefix GI_TYPELIB_PATH : "${stdenv.lib.makeSearchPath "lib/girepository-1.0" testDeps}"
   '';
 
```
