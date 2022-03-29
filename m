From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.9.1 -> 3.10.2
Date: Tue, 29 Mar 2022 06:01:12 +0000
Message-ID: <165322.c1081436384@nixpkgs.nixlore.dev>
In-Reply-To: <165322@nixpkgs.nixlore.dev>
References: <165322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165322#issuecomment-1081436384
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ventured on this path as well, and ran into issues

`geos-config` would print wrong paths for cflags and ldflags

I patched it by 

```
 postPatch = ''
    substituteInPlace tools/geos-config.in \
      --replace "@libdir@"         "@prefix@/lib" \
      --replace "@includedir@"         "@prefix@/include" \
  '';
```

seems to be working fine after that

also, you can probably remove `configureFlags`
