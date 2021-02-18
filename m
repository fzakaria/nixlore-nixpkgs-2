From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] golangci-lint: 1.36.0 -> 1.37.0
Date: Thu, 18 Feb 2021 09:10:50 +0000
Message-ID: <113568.c781198033@nixpkgs.nixlore.dev>
In-Reply-To: <113568@nixpkgs.nixlore.dev>
References: <113568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113568#issuecomment-781198033
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113568` at 4e924dac run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- golangci-lint <https://gist.github.com/066a375f0e367aadbc855e94287cb030>

  2 suggestions:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/tools/golangci-lint/default.nix:22:3:
```
   |
22 |   buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version} -X main.commit=${src.rev} -X main.date=19700101-00:00:00" ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/golangci-lint/default.nix:34:5:
```
   |
34 |     license = licenses.gpl3;
   |     ^
```
