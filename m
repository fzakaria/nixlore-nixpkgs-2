From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: Disable the XOAUTH2 support by default as it caused regressions
Date: Sun, 04 Jun 2023 21:30:52 +0000
Message-ID: <235959.c1575740307@nixpkgs.nixlore.dev>
In-Reply-To: <235959@nixpkgs.nixlore.dev>
References: <235959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235959#issuecomment-1575740307
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does, but you have to replace `${cyrus_sasl}` with the /nix/store-path and I just realized that I was technically looking at the `out` output. To have it documented here:
```
$ tree $(nix-build -A cyrus_sasl.out)
/nix/store/2cxaxhfs21rbm0j2fxaa0ipyfk01m46p-cyrus-sasl-2.1.28
└── lib
    ├── libsasl2.la
    ├── libsasl2.so -> libsasl2.so.3.0.0
    ├── libsasl2.so.3 -> libsasl2.so.3.0.0
    ├── libsasl2.so.3.0.0
    └── sasl2
        ├── libanonymous.la
        ├── libanonymous.so -> libanonymous.so.3.0.0
        ├── libanonymous.so.3 -> libanonymous.so.3.0.0
        ├── libanonymous.so.3.0.0
        ├── libcrammd5.la
        ├── libcrammd5.so -> libcrammd5.so.3.0.0
        ├── libcrammd5.so.3 -> libcrammd5.so.3.0.0
        ├── libcrammd5.so.3.0.0
        ├── libdigestmd5.la
        ├── libdigestmd5.so -> libdigestmd5.so.3.0.0
        ├── libdigestmd5.so.3 -> libdigestmd5.so.3.0.0
        ├── libdigestmd5.so.3.0.0
        ├── libgs2.la
        ├── libgs2.so -> libgs2.so.3.0.0
        ├── libgs2.so.3 -> libgs2.so.3.0.0
        ├── libgs2.so.3.0.0
        ├── libgssapiv2.la
        ├── libgssapiv2.so -> libgssapiv2.so.3.0.0
        ├── libgssapiv2.so.3 -> libgssapiv2.so.3.0.0
        ├── libgssapiv2.so.3.0.0
        ├── liblogin.la
        ├── liblogin.so -> liblogin.so.3.0.0
        ├── liblogin.so.3 -> liblogin.so.3.0.0
        ├── liblogin.so.3.0.0
        ├── libotp.la
        ├── libotp.so -> libotp.so.3.0.0
        ├── libotp.so.3 -> libotp.so.3.0.0
        ├── libotp.so.3.0.0
        ├── libplain.la
        ├── libplain.so -> libplain.so.3.0.0
        ├── libplain.so.3 -> libplain.so.3.0.0
        ├── libplain.so.3.0.0
        ├── libsasldb.la
        ├── libsasldb.so -> libsasldb.so.3.0.0
        ├── libsasldb.so.3 -> libsasldb.so.3.0.0
        ├── libsasldb.so.3.0.0
        ├── libscram.la
        ├── libscram.so -> libscram.so.3.0.0
        ├── libscram.so.3 -> libscram.so.3.0.0
        └── libscram.so.3.0.0

2 directories, 44 files

$ tree $(nix-build -A cyrus-sasl-xoauth2)
/nix/store/2hnpk16fapqx7zcq35nhz8pj6j8hnj2z-cyrus-sasl-xoauth2-0.2
└── lib
    └── sasl2
        ├── libxoauth2.la
        ├── libxoauth2.so -> libxoauth2.so.0.0.0
        ├── libxoauth2.so.0 -> libxoauth2.so.0.0.0
        └── libxoauth2.so.0.0.0

2 directories, 4 files

```

Anyway, thanks for the review and your other reply :)

I'll self-merge this now as it fixes a regression (other changes can always be made in followup PRs).

PS: https://github.com/moriyoshi/cyrus-sasl-xoauth2 doesn't really seem maintained anymore (as mentioned in the commit).
