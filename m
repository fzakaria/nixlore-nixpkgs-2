From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: static build of postgresql (and thus libpq) fails
Date: Mon, 19 Sep 2022 13:53:00 +0000
Message-ID: <191920.c1251052009@nixpkgs.nixlore.dev>
In-Reply-To: <191920@nixpkgs.nixlore.dev>
References: <191920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191920#issuecomment-1251052009
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `icuEnabled` to false, the build fails with

```
/nix/store/q8zpwwa77zaa5h0p15iiid26g5ak6s7l-x86_64-unknown-linux-musl-binutils-2.38/bin/x86_64-unknown-linux-musl-ld:
  /nix/store/bgsjggllvcb8bs47mnpyz25rq0jvb7qz-libxml2-static-x86_64-unknown-linux-musl-2.9.14/lib/libxml2.a(nanohttp.o):
    in function `xmlNanoHTTPRead':
      > (.text+0x10f8): undefined reference to `inflate'
```

For whatever it's worth `pkgsStatic.xml2` builds successfully, while `pkgsStatic.xmlstarlet` fails similarly. (Both of these also depend on `libxml`; trying to figure out whether this is a fundamental problem with `pkgsStatic` and `libxml`.)
