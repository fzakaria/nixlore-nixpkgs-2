From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.82.0 -> 7.83.0
Date: Sat, 30 Apr 2022 08:52:39 +0000
Message-ID: <170654.c1113951499@nixpkgs.nixlore.dev>
In-Reply-To: <170654@nixpkgs.nixlore.dev>
References: <170654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170654#issuecomment-1113951499
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it would be nice if not literally everything would be rebuild when changing curl but I am not sure how realistic that is.

After you mentioned it I had a look and I was quite confused to find out darwin stdenv has curl in it, and in stage 1 even. I found a related issue https://github.com/NixOS/nixpkgs/issues/9655, which look at the resulting stdenv, but the closure for building the various stages is even bigger, it even includes python3. I had a look at the PRs in the repo and there's 1281 PRs with the `rebuild-darwin-stdenv` label, but only 788 of them have the `rebuild-linux-stdenv`. Most of them are darwin specific changes, or changes that should rebuild stdenv because they affect llvm, but there's also changes to curl, openssl and python:
https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A10.rebuild-darwin-stdenv+-label%3A10.rebuild-linux-stdenv+
