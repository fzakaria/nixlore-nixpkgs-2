From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion when evaluating NetBSD
Date: Wed, 14 Apr 2021 10:21:55 +0000
Message-ID: <119323.c819409106@nixpkgs.nixlore.dev>
In-Reply-To: <119323@nixpkgs.nixlore.dev>
References: <119323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119323#issuecomment-819409106
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean that cc depends on openssl somehow?

Yes via fetchcvs which needs openssh which depends on openssl. At least that's what it looks like when instantiating `pkgsCross.amd64-netbsd.stdenv` which is a even more minimal reproducer.
