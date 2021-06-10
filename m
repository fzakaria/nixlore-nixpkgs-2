From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Thu, 10 Jun 2021 20:36:31 +0000
Message-ID: <126531.c859041165@nixpkgs.nixlore.dev>
In-Reply-To: <126531@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#issuecomment-859041165
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126531` at c95e38f8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- nixos-install-tools
- vikunja-api
- vikunja-frontend

--------

Result of `nixpkgs-review pr 126531` at c95e38f8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- nixos-install-tools
- vikunja-api
- vikunja-frontend

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/vikunja/frontend.nix:12:3:
```
   |
12 |   buildInputs = [ unzip ];
   |   ^
```
