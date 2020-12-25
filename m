From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix cross-compilation with CGO_ENABLED=1
Date: Fri, 25 Dec 2020 15:31:54 +0000
Message-ID: <107553.c751263617@nixpkgs.nixlore.dev>
In-Reply-To: <107553@nixpkgs.nixlore.dev>
References: <107553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107553#issuecomment-751263617
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah the issue is that it's using `go.stdenv`, which is the `stdenv` used to *build* the go compiler. It's been that way since the beginning of this file in https://github.com/NixOS/nixpkgs/commit/28435e47b149623dd55b83aee3b016063d9d391b, so can't tell why it's that way.

If you make it `stdenv` instead, then it will be the right `stdenv` and you will get the right env vars.
