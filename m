From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.mpi4py` fails tests with segfault on unstable
Date: Sat, 28 Jan 2023 07:05:50 +0000
Message-ID: <212220.c1407314644@nixpkgs.nixlore.dev>
In-Reply-To: <212220@nixpkgs.nixlore.dev>
References: <212220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212220#issuecomment-1407314644
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there's a bunch of ways to start openmpi, with many many options and some combinations may lead to such segfault. I see that before the backtrace, there's an UCX error about the tcp interface not found. Then, the OFI BTL seems to be used. But OFI (open fabric interface) is meant to be used on computing nodes hosting a specific network interface. I suggest trying to force the mpi4py test to use the "VADER" or "SELF" interface:
`--mca btl vader,self` or `export OMPI_MCA_btl="vader,self"`
You may also try `--mca pml ob1 --mca btl tcp,vader,self` or `--mca pml ob1 --mca btl vader,self`
