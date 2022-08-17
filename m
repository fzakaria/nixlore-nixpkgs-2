From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 17 Aug 2022 03:42:39 +0000
Message-ID: <186975.c1217424970@nixpkgs.nixlore.dev>
In-Reply-To: <186975@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#issuecomment-1217424970
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an evaluation error in `nixosTests.docker-tools` on `x86_64-linux` and it seems we should run those tests on all system types:

`nixos/tests/all-tests.nix`:
```diff
-  docker-tools = handleTestOn ["x86_64-linux"] ./docker-tools.nix {};
+  docker-tools = handleTest ./docker-tools.nix {};
```
