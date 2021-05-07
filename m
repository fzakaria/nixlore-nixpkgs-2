From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.so: $LIB dynamic linking tokens expand to lib instead of lib32 on 32bit
Date: Fri, 07 May 2021 17:20:43 +0000
Message-ID: <101597.c834635535@nixpkgs.nixlore.dev>
In-Reply-To: <101597@nixpkgs.nixlore.dev>
References: <101597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101597#issuecomment-834635535
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some "multi-lib stdenv" but I don't know the status:
```nix
{
  # A stdenv capable of building 32-bit binaries.  On x86_64-linux,
  # it uses GCC compiled with multilib support; on i686-linux, it's
  # just the plain stdenv.
  stdenv_32bit = lowPrio (if stdenv.hostPlatform.is32bit then stdenv else multiStdenv);
}
```
