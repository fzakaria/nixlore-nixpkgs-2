From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-udev-rules: 20201003 -> 20210302
Date: Tue, 02 Mar 2021 19:23:55 +0000
Message-ID: <114876.c789153350@nixpkgs.nixlore.dev>
In-Reply-To: <114876@nixpkgs.nixlore.dev>
References: <114876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114876#issuecomment-789153350
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114876` at aff14c28 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- android-udev-rules <https://gist.github.com/9c325f442bd42498301d36c9eedceb40>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/android-udev-rules/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/android-udev-rules/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
