From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: add libintl dependency on darwin
Date: Mon, 09 May 2022 22:38:00 +0000
Message-ID: <172230.c1121650370@nixpkgs.nixlore.dev>
In-Reply-To: <172230@nixpkgs.nixlore.dev>
References: <172230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172230#issuecomment-1121650370
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `dbus` should not be used on OSX, it seems we need to disable it explicitly. In `meson_options.txt`, the `dbus` feature is declared `auto`, and `nixpkgs` defaults `auto` to `required`. We could fix this by adding to `mesonFlags`:

```
++ lib.optional stdenv.isDarwin "-Ddbus=disabled"
```

You're right that this then runs into further issues, and I agree it could be best to take it one step at a time.
