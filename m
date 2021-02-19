From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eksctl: 0.37.0 -> 0.38.0
Date: Fri, 19 Feb 2021 03:13:15 +0000
Message-ID: <113665.c781784604@nixpkgs.nixlore.dev>
In-Reply-To: <113665@nixpkgs.nixlore.dev>
References: <113665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113665#issuecomment-781784604
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113665` at 19046e73 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- eksctl <https://gist.github.com/cf4f1a82444267a3b2c1b55838faadc3>

  2 suggestions:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/admin/eksctl/default.nix:22:3:
```
   |
22 |   buildFlagsArray = [
   |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/tools/admin/eksctl/default.nix:20:3:
```
   |
20 |   buildFlags = [ "-tags netgo" "-tags release" ];
   |   ^
```
