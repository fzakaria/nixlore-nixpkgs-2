From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmpi: build fails on aarch64-darwin
Date: Tue, 29 Jun 2021 09:25:26 +0000
Message-ID: <127608.c870432688@nixpkgs.nixlore.dev>
In-Reply-To: <127608@nixpkgs.nixlore.dev>
References: <127608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127608#issuecomment-870432688
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`___stack_chk_guard` seems to hint at the stack-protector hardening, so perhaps something like
```
hardeningDisable = lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) [ "stackprotector" ];
```
could work around that?  (no idea what's the real cause though, and I have no Darwin machine at hand)
