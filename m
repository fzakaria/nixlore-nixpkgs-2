From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: allow openssl override
Date: Sat, 13 Feb 2021 23:23:41 +0000
Message-ID: <112989.c778692687@nixpkgs.nixlore.dev>
In-Reply-To: <112989@nixpkgs.nixlore.dev>
References: <112989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112989#issuecomment-778692687
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to work, yes, and

```
nix-build -E "with import ./. {}; erlang.override { openssl = openssl_1_1; }"
```

is also okay, since `erlang` is an alias of `beam.interpreters.erlang`.
