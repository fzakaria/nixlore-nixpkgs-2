From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.9 -> 1.1.0
Date: Sat, 16 Sep 2023 23:12:07 +0000
Message-ID: <254532.c1722337476@nixpkgs.nixlore.dev>
In-Reply-To: <254532@nixpkgs.nixlore.dev>
References: <254532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254532#issuecomment-1722337476
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke `curl` and `python3.pkgs.brotlicffi` on darwin. See https://github.com/NixOS/nixpkgs/pull/254963#issuecomment-1722317697.


Curl builds fine on f4f431907f93528c6010b7269007504d39afa15a, fails on eb1c63ee5e5b535c1e4e08c007be2f818c4122a7.

```
curl-aarch64-darwin> checking run-time libs availability... failed
curl-aarch64-darwin> configure: error: one or more libs available at link-time are not available run-time. Libs used at link-time: -lnghttp2 -lidn2 -lssh2 -lssh2 -lssl -lcrypto -lssl -lcrypto -lgssapi_krb5 -lresolv -lzstd -lzstd -lbrotlidec -lbrotlidec -lz 
```
