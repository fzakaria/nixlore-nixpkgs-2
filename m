From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 0.5.0 -> 0.6.0
Date: Fri, 19 Feb 2021 10:12:28 +0000
Message-ID: <113673.c781976694@nixpkgs.nixlore.dev>
In-Reply-To: <113673@nixpkgs.nixlore.dev>
References: <113673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113673#issuecomment-781976694
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113673` at 1f1f14f5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nerdctl <https://gist.github.com/86b293ca1e2165dfefe064dfa6811a2c>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/nerdctl/default.nix:25:3:
```
   |
25 |   buildFlagsArray = [
   |   ^
```
