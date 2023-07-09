From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.10.4_=E2=86=92_2.11.4?=
Date: Sun, 09 Jul 2023 20:52:53 +0000
Message-ID: <241700.c1627821723@nixpkgs.nixlore.dev>
In-Reply-To: <241700@nixpkgs.nixlore.dev>
References: <241700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241700#issuecomment-1627821723
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says https://github.com/NixOS/nixpkgs/commit/7d9be8a366921ed8193a4b58a8e8bde5f94daa1d `libxml2: 2.10.4 → 2.11.4` broke `gupnp` in `staging` as:

```
$ nix build --no-link -f. gupnp -L
...
gupnp> ../libgupnp/gupnp-control-point.c: In function 'got_description_url':
gupnp> ../libgupnp/gupnp-control-point.c:616:17: error: 'xmlRecoverMemory' is deprecated [-Werror=deprecated-declarations]
gupnp>   616 |                 xml_doc = xmlRecoverMemory (msg->response_body->data,
gupnp>       |                 ^~~~~~~
```

Probably fixed by https://github.com/GNOME/gupnp/commit/80e68995b745a5900eaaa1d0c424d3a9d354e42d (part of released `1.6.4` 1 week ago).
