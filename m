From: "nathan-at-least" <nathan-at-least@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libtool macros include many hardcoded `/usr/bin/file` instances
Date: Tue, 22 Sep 2020 06:47:31 +0000
Message-ID: <98440.c696540311@nixpkgs.nixlore.dev>
In-Reply-To: <98440@nixpkgs.nixlore.dev>
References: <98440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98440#issuecomment-696540311
X-GitHub-Login: nathan-at-least
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: In my own package's derivation which uses `stdenv.mkDerivation` I added this attribute:

```
    preConfigure = ''sed -i 's,/usr/bin/file,${file}/bin/file,g' ./configure'';
```

Additionally `file` is in `nativeBuildInputs`. This seems to fix the issue for my package. I still believe this is a relevant issue for the libtool derivation itself, since this will impact any downstream derivation that hits those code paths.
