From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: fix failing builds
Date: Mon, 17 May 2021 09:28:46 +0000
Message-ID: <123331.c842172188@nixpkgs.nixlore.dev>
In-Reply-To: <123331@nixpkgs.nixlore.dev>
References: <123331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123331#issuecomment-842172188
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123331` at 042b1305 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- pig
- spark

  2 packages built successfully:

- hadoop_3_0
- hadoop_3_1

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/cluster/hadoop/default.nix:90:9:
```
   |
90 |         installPhase = ''
   |         ^
```
