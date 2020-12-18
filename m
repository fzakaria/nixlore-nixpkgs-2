From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8822ce: init at v5.9.0.3b
Date: Fri, 18 Dec 2020 09:06:07 +0000
Message-ID: <101317.c747959782@nixpkgs.nixlore.dev>
In-Reply-To: <101317@nixpkgs.nixlore.dev>
References: <101317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101317#issuecomment-747959782
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps if there is any way to know which kernel version this stops being compatible with? Is it possible to prevent this in nix from being built with those kernels?

Definitely it's possible - you just need to assert before `mkDerivation` that the version is old enough and `throw` a proper message otherwise. @pickfire please use `lib.asserts.assertMsg` (https://nixos.org/manual/nixpkgs/stable/#sec-functions-library) and `lib.strings.versionOlder`
