From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.6.7 -> 2.7.3
Date: Mon, 10 May 2021 11:51:34 +0000
Message-ID: <120058.c836601451@nixpkgs.nixlore.dev>
In-Reply-To: <120058@nixpkgs.nixlore.dev>
References: <120058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120058#issuecomment-836601451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`getLib` and similar behave in the way that if you've specified an output once, it won't change.  For example, `getLib (getBin pkgs.foo)` will prefer `.bin`.  I suspect something like that happened here with `stdenv.cc.cc` (in clang case only, apparently).

EDIT: keyword `.outputUnspecified`
