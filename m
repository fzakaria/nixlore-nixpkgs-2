From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lilypond build may need FONTCONFIG configuration
Date: Sat, 29 Apr 2023 15:24:55 +0000
Message-ID: <209525.c1528812028@nixpkgs.nixlore.dev>
In-Reply-To: <209525@nixpkgs.nixlore.dev>
References: <209525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209525#issuecomment-1528812028
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! I can try to help. Probably you'll want to edit https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/lilypond/default.nix. `stdenv.isDarwin` will surely come in handy too. Maybe something like this?

```nix
{ stdenv, lib # ...
, freefont_ttf
# ...
}:

stdenv.mkDerivation rec {
  # ...
  FONTCONFIG_FILE = lib.optional stdenv.isDarwin makeFontsConf {
    fontDirectories = [ freefont_ttf ];
  };
  # ...
}
```
