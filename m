From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.1.1 -> 1.2.0
Date: Sun, 30 Jul 2023 09:43:51 +0000
Message-ID: <243966.c1657093238@nixpkgs.nixlore.dev>
In-Reply-To: <243966@nixpkgs.nixlore.dev>
References: <243966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243966#issuecomment-1657093238
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says ce52bf9cc39c66850a399cb573b50bce809658c5 `meson: 1.1.1 -> 1.2.0` broke `gupnp` in `staging` as:

```
$ nix build --no-link -f. gupnp -L
...
gupnp> meson.build:1:0: ERROR: Unexpected "[provides]" section, did you mean "[provide]"?
```
