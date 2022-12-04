From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: init at 1.14.1
Date: Sun, 04 Dec 2022 16:10:20 +0000
Message-ID: <197222.c1336453689@nixpkgs.nixlore.dev>
In-Reply-To: <197222@nixpkgs.nixlore.dev>
References: <197222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197222#issuecomment-1336453689
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If those are completely useless for NixOS because they are not patched or whatever, yes.
>But it may make it harder to maintain the package if they change this kind of stuff.

Yes, they are completely useless to the library once installed, as the wrapper instructs the interpreter to use the libraries provided by Nixpkgs.
Unfortunately, I just discovered that the required environment variables _are not_ passed to the test runner, so the tests rely on the pre-compiled libraries. Do you happen to know how should I do it? I never quite wrapped my head around hooks and such, and simply exporting the variables as part of the preCheck phase does not seem to be of any help (here is a draft):
```
preCheck = ''
     export PMIP_CBC_LIBRARY=${cbc}/lib/libCbcSolver.${if stdenv.isDarwin then "dylib" else "so"}
   '' + lib.optionalString gurobiSupport ''
     export GUROBI_HOME=${if builtins.isNull gurobiHome then gurobi.outPath else gurobiHome}
'';
```
