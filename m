From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscontrol: 3.6.0 -> 3.7.0
Date: Sat, 20 Feb 2021 20:59:33 +0000
Message-ID: <113824.c782748645@nixpkgs.nixlore.dev>
In-Reply-To: <113824@nixpkgs.nixlore.dev>
References: <113824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113824#issuecomment-782748645
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113824` at ceeccb2c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dnscontrol <https://gist.github.com/6157915d2d009c283fee0403c70c0c6c>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/dnscontrol/default.nix:18:3:
```
   |
18 |   buildFlagsArray = [ "-ldflags=-s -w" ];
   |   ^
```
