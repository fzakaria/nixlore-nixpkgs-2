From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix flake check fails when pkgs.pre-commit is a dependency
Date: Fri, 27 May 2022 17:01:06 +0000
Message-ID: <174847.c1139802756@nixpkgs.nixlore.dev>
In-Reply-To: <174847@nixpkgs.nixlore.dev>
References: <174847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174847#issuecomment-1139802756
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can think of a couple:
- drop `i686-linux` from your flake if that fits your model
- conditionally disable some tests on `i686-linux`. `lib.optionalAttrs` can help, [example from one of my projects](https://github.com/lourkeur/miniguest/blob/471740f66f22933e3e611d245b43aa136dcc72e9/checks/declarative-management.nix#L53). (Or you can use `if then else` directly)

I'm also assuming there isn't a sensible way to fix dotnet-sdk on Intel32 but that's a hunch.
