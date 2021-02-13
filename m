From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2_proxy: 7.0.0 -> 7.0.1
Date: Sat, 13 Feb 2021 01:05:38 +0000
Message-ID: <112953.c778535533@nixpkgs.nixlore.dev>
In-Reply-To: <112953@nixpkgs.nixlore.dev>
References: <112953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112953#issuecomment-778535533
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112953` at 865ad567 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- oauth2_proxy <https://gist.github.com/72069678f50fca65a93a43a7c3eb7f7a>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/servers/oauth2_proxy/default.nix:17:3:
```
   |
17 |   buildFlagsArray = ("-ldflags=-X main.VERSION=${version}");
   |   ^
```
