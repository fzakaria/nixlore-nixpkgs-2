From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.1.0 -> 1.1.1
Date: Sat, 20 Jun 2020 09:55:48 +0000
Message-ID: <91126.r434417441@nixpkgs.nixlore.dev>
In-Reply-To: <91126@nixpkgs.nixlore.dev>
References: <91126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91126#pullrequestreview-434417441
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small cleanup suggestion for the derivation:

Maybe you could replace

```
  buildInputs = with stdenv.lib; [ ]
    ++ optionals stdenv.isDarwin [ Security CoreServices ];
```
by:
```
buildInputs = stdenv.lib.optionals stdenv.isDarwin [ Security CoreServices ];
```
(`optionals` will return an empty list when the conditional fails)
