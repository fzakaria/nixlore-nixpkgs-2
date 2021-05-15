From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ErlangR24: init at 24.0
Date: Sat, 15 May 2021 00:00:30 +0000
Message-ID: <122723.c841560915@nixpkgs.nixlore.dev>
In-Reply-To: <122723@nixpkgs.nixlore.dev>
References: <122723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122723#issuecomment-841560915
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this setting in my darwin con `    buildCores = 4;` but `echo $NIX_BUILD_CORES` returns nothing, so that variable is not set in my environment.
However, when you say that the build takes 28 min, for me that would be super fast.
When I ran the build for this PR, to build everything it took about 6-7 hours. I usually run it before I go to sleep.
my laptop is a 2015 macbook pro, so that might be the case then.

looking at the generic.nix file, parallelBuild defaults to false. Maybe that is the problem then. Did you override this on your laptop?
There is also a comment
 `# On some machines, parallel build reliably crashes on `GEN    asn1ct_eval_ext.erl` step`
Maybe you found another failure mode for parallel build.
