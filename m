From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 11.0.0 -> 11.0.1
Date: Wed, 28 Apr 2021 13:04:45 +0000
Message-ID: <121020.c828438754@nixpkgs.nixlore.dev>
In-Reply-To: <121020@nixpkgs.nixlore.dev>
References: <121020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121020#issuecomment-828438754
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121020` at debc084c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- groonga
- postgresqlPackages.pgroonga (postgresql11Packages.pgroonga)

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/servers/search/groonga/default.nix:33:5:
```
   |
33 |     license     = licenses.lgpl21;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/search/groonga/default.nix:17:3:
```
   |
17 |   buildInputs = with lib;
   |   ^
```
--------

Result of `nixpkgs-review pr 121020` at debc084c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- groonga
- postgresqlPackages.pgroonga (postgresql11Packages.pgroonga)
