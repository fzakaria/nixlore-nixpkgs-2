From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 4.3.2 -> 4.6.2
Date: Thu, 18 Feb 2021 08:45:02 +0000
Message-ID: <113565.c781181791@nixpkgs.nixlore.dev>
In-Reply-To: <113565@nixpkgs.nixlore.dev>
References: <113565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113565#issuecomment-781181791
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113565` at 2e20907c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gdu <https://gist.github.com/590cec985f65d2c41eafe5fcc483aa97>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/system/gdu/default.nix:20:3:
```
   |
20 |   buildFlagsArray = [ "-ldflags=-s -w -X github.com/dundee/gdu/build.Version=${version}" ];
   |   ^
```
