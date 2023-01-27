From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootTools: fix build by fixing -idirafter ordering
Date: Fri, 27 Jan 2023 08:34:07 +0000
Message-ID: <212919.c1406177852@nixpkgs.nixlore.dev>
In-Reply-To: <212919@nixpkgs.nixlore.dev>
References: <212919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212919#issuecomment-1406177852
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not quite work for cross like `pkgsCross.aarch64-multiplatform.ubootRaspberryPi4_64bit`. Looking why.

Ah, `buildPackages.stdenv.cc` needs the same `-idirafter` treatment as `stdenv.cc`. Fixed.
