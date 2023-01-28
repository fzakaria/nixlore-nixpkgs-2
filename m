From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs: fix splice through unsupported hosts
Date: Sat, 28 Jan 2023 17:19:37 +0000
Message-ID: <212832.c1407444041@nixpkgs.nixlore.dev>
In-Reply-To: <212832@nixpkgs.nixlore.dev>
References: <212832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212832#issuecomment-1407444041
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can fix this by using the same mechanism used to implement the meta checks themselves: `lib.extendDerivation`. Now, attempting to access `drvPath` or `outPath` on an attribute that fails the validity check will produce the same error as before, but other accesses will be allowed through, fixing splicing.

Interesting trick. Could this also fix overriding a package that has `disabled = true` in `pkgs/development/interpreters/python/mk-python-derivation.nix`?
