From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] Misc static improvements (mainly ocaml and a regression linked to b0b5ef7286dca098f40f5075175105c3c0dfbe05)
Date: Mon, 16 Aug 2021 23:54:21 +0000
Message-ID: <133008.c899891513@nixpkgs.nixlore.dev>
In-Reply-To: <133008@nixpkgs.nixlore.dev>
References: <133008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133008#issuecomment-899891513
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Nice attempt. That does work, but I think it will be even easier if we make `mkDerivation` an argument to `stdenv` with a default argument. Then we can do
```
stdenv.override (old: {
  mkDerivation = ... old.mkDerivation ...;
})
```
and it will "just work", no `mapMakeDerivation...` needed.

Mind giving that a shot?
