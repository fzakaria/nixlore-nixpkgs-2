From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starboard-octant-plugin: 0.9.1 -> 0.9.2
Date: Mon, 15 Feb 2021 11:47:06 +0000
Message-ID: <113191.c779169461@nixpkgs.nixlore.dev>
In-Reply-To: <113191@nixpkgs.nixlore.dev>
References: <113191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113191#issuecomment-779169461
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113191` at ebe14573 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- starboard-octant-plugin <https://gist.github.com/e2e9d148eec8c88ef98732295885ba37>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/octant/plugins/starboard-octant-plugin.nix:16:3:
```
   |
16 |   buildFlagsArray = [ "-ldflags=" "-s" "-w" ];
   |   ^
```
