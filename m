From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.mpi4py` fails tests with segfault on unstable
Date: Sat, 28 Jan 2023 10:02:25 +0000
Message-ID: <212220.c1407363838@nixpkgs.nixlore.dev>
In-Reply-To: <212220@nixpkgs.nixlore.dev>
References: <212220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212220#issuecomment-1407363838
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, there's a bunch of ways to start openmpi, with many many options and some combinations may lead to such segfault.

That is true, but I think the default should just work and not segfault. You can make the tests in mpi4py pass by setting `OMPI_MCA_btl="vader,self` in its test phase, but I don't think this is a good solution. Rather should the auto-detect mechanism just work without crashing. 
EDIT: this could be an acceptable solution if the failure is specific to the builder's sandbox, but does not appear if used outside the sandbox.
