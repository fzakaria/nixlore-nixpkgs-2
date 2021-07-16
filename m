From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancy-motd: unstable-2021-07-04 -> unstable-2021-07-15
Date: Fri, 16 Jul 2021 00:34:54 +0000
Message-ID: <130315.c881094327@nixpkgs.nixlore.dev>
In-Reply-To: <130315@nixpkgs.nixlore.dev>
References: <130315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130315#issuecomment-881094327
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130315` at 8c504460 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fancy-motd

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/system/fancy-motd/default.nix:14:3:
```
   |
14 |   buildInputs = [ bc curl figlet fortune gawk iproute2 ];
   |   ^
```
