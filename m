From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: 3.22.0 -> 3.22.1
Date: Thu, 18 Feb 2021 07:07:33 +0000
Message-ID: <113554.c781108885@nixpkgs.nixlore.dev>
In-Reply-To: <113554@nixpkgs.nixlore.dev>
References: <113554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113554#issuecomment-781108885
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113554` at 6ba00ae0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- doppler <https://gist.github.com/db7c173bcdd933422137449c199b0634>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/security/doppler/default.nix:16:3:
```
   |
16 |   buildFlagsArray = "-ldflags=-X github.com/DopplerHQ/cli/pkg/version.ProgramVersion=v${version}";
   |   ^
```
