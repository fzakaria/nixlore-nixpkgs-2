From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch-lts: 2.5.9 -> 2.5.12
Date: Sun, 04 Apr 2021 18:22:37 +0000
Message-ID: <118485.c813077816@nixpkgs.nixlore.dev>
In-Reply-To: <118485@nixpkgs.nixlore.dev>
References: <118485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118485#issuecomment-813077816
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118485` at 079dd989 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openvswitch-lts

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/openvswitch/lts.nix:23:3:
```
   |
23 |   buildInputs = [ util-linux openssl libcap_ng python2 perl procps which ];
   |   ^
```
- warning: unused-argument

Unused argument: `iproute`.
Near pkgs/os-specific/linux/openvswitch/lts.nix:2:40:
```
  |
2 | , procps, libcap_ng, openssl, python2, iproute , perl
  |                                        ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/openvswitch/lts.nix:23:3:
```
   |
23 |   buildInputs = [ util-linux openssl libcap_ng python2 perl procps which ];
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/openvswitch/lts.nix:18:15:
```
   |
18 |   patches = [ ./patches/lts-ssl.patch ];
   |               ^
```
