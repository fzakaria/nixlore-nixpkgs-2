From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStatic: set derivation name to "nix-static-${version}"
Date: Tue, 13 Apr 2021 09:57:33 +0000
Message-ID: <119310.c818611434@nixpkgs.nixlore.dev>
In-Reply-To: <119310@nixpkgs.nixlore.dev>
References: <119310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119310#issuecomment-818611434
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `overrideDerivation` is evil, maybe this could be fixed at the source, namely in the `nix` derivation? I.e. do
```
name = "nix" + (if enableStatic then "-static" else "");
```
and somehow prevent the `x86_64-unknown-linux-musl` part from being appended (which is probably a bug in itself, since that stuff shouldn't be in the version attribute).
