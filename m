From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starboard-octant-plugin: 0.9.0 -> 0.9.1
Date: Fri, 12 Feb 2021 17:37:17 +0000
Message-ID: <112924.c778337548@nixpkgs.nixlore.dev>
In-Reply-To: <112924@nixpkgs.nixlore.dev>
References: <112924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112924#issuecomment-778337548
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112924` at 5fc6a48d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- starboard-octant-plugin <https://gist.github.com/9862b1bf452d0c39fc7600d3d6aa29ca>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/octant/plugins/starboard-octant-plugin.nix:16:3:
```
   |
16 |   buildFlagsArray = [ "-ldflags=" "-s" "-w" ];
   |   ^
```
