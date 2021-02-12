From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holo-build: init at 1.6.1
Date: Fri, 12 Feb 2021 16:15:10 +0000
Message-ID: <112913.c778289769@nixpkgs.nixlore.dev>
In-Reply-To: <112913@nixpkgs.nixlore.dev>
References: <112913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112913#issuecomment-778289769
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112913` at 06ef1605 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- holo-build <https://gist.github.com/2c355b8fcbb0fa8cf2c32206122c7cf4>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/package-management/holo-build/default.nix:28:3:
```
   |
28 |   buildFlagsArray = [ "-ldflags=-s -w -X github.com/holocm/holo-build/src/holo-build/common.version=${version}" ];
   |   ^
```
