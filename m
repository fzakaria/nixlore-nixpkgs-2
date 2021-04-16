From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Fri, 16 Apr 2021 08:40:07 +0000
Message-ID: <119362.c821019589@nixpkgs.nixlore.dev>
In-Reply-To: <119362@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#issuecomment-821019589
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xworld21 So, you change `path` of the outer `buildEnv` to process `pkgList.bin`. This means that the symlinks for `pkgList.nonbin` will be processed and stored twice. If we are to introduce this inner `buildEnv`, it would make sense to have it process `pkgList.bin` that is a shorter list than `pkgList.nonbin`.

/rebase master
