From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.20.4 -> 1.20.5
Date: Fri, 19 Mar 2021 17:01:28 +0000
Message-ID: <116940.c802978378@nixpkgs.nixlore.dev>
In-Reply-To: <116940@nixpkgs.nixlore.dev>
References: <116940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116940#issuecomment-802978378
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116940` at 7d184253 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kubectl <https://gist.github.com/ee6736049419c4684aa5f0389514d194>
- kubernetes <https://gist.github.com/95e402fdad7b44f73af6423e6d498ab3>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/kubernetes/default.nix:36:15:
```
   |
36 |   patches = [ ./fixup-addonmanager-lib-path.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/cluster/kubernetes/default.nix:61:3:
```
   |
61 |   installPhase = ''
   |   ^
```
