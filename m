From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compiller mismatch, bootstrap is leaking into stdenv
Date: Tue, 18 May 2021 15:20:32 +0000
Message-ID: <123467.c843264782@nixpkgs.nixlore.dev>
In-Reply-To: <123467@nixpkgs.nixlore.dev>
References: <123467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123467#issuecomment-843264782
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see any problem in here.  Things I see and _don't_ think they're issues:
- some parts are compiled by older GCC 8 from bootstrap, notably our glibc
- some packages record _version_ of the compiler that was used on them (glibc as you pointed out)

Bootstrapping tools have inherent trust complications, so it makes sense not to update them too often.  In our case it's also technically a little more complicated than other changes.
