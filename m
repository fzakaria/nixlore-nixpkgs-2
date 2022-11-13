From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepwave: 0.0.14 -> 0.0.17
Date: Sun, 13 Nov 2022 18:42:03 +0000
Message-ID: <200784.c1312794714@nixpkgs.nixlore.dev>
In-Reply-To: <200784@nixpkgs.nixlore.dev>
References: <200784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200784#issuecomment-1312794714
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems likely that the package is handling build parallelism wrong.  On a 24-machines where the build is ran with `--cores 16` I'm getting loads above 100 (e.g. around 120) even though it should conform to the set 16 at least roughly.  (nothing else being done at the time)  If someone with a large machine happens (by chance) to run multiple similarly "demanding" builds at once, they can get into trouble, usually through exhausting RAM.
