From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1: initialRamdiskSecretAppender does not respect boot.initrd.compressor
Date: Sun, 14 Jun 2020 14:58:56 +0000
Message-ID: <90352.c643778249@nixpkgs.nixlore.dev>
In-Reply-To: <90352@nixpkgs.nixlore.dev>
References: <90352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90352#issuecomment-643778249
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably would be a good idea to handle the non-determinism introduced by the host filesystem when using find.

https://github.com/NixOS/nixpkgs/blob/e36c7e61c39bb78ab6bf0b0894ed418af4ab5f03/pkgs/build-support/kernel/make-initrd.sh#L43

Seems to do that with `find` piped to `sort` but it also has a lot more arguments to `cpio` as well.
