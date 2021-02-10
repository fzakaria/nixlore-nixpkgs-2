From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 10.1.1 -> 11.0.0
Date: Wed, 10 Feb 2021 09:10:38 +0000
Message-ID: <112629.c776558124@nixpkgs.nixlore.dev>
In-Reply-To: <112629@nixpkgs.nixlore.dev>
References: <112629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112629#issuecomment-776558124
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112629` at bc6a191e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- groonga <https://gist.github.com/8979246f34c087da9743859f1f63e8ec>
- postgresqlPackages.pgroonga <https://gist.github.com/68770f2e2e439fd39007a1fe85985851> (postgresql11Packages.pgroonga)

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/search/groonga/default.nix:17:3:
```
   |
17 |   buildInputs = with lib;
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/servers/search/groonga/default.nix:33:5:
```
   |
33 |     license     = licenses.lgpl21;
   |     ^
```
