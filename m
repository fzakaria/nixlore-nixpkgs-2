From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monolith: 2.4.1 -> 2.6.1
Date: Sun, 15 Aug 2021 07:39:02 +0000
Message-ID: <134051.c899009939@nixpkgs.nixlore.dev>
In-Reply-To: <134051@nixpkgs.nixlore.dev>
References: <134051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134051#issuecomment-899009939
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134051` at 0daff52e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- monolith

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`checkFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/backup/monolith/default.nix:27:3:
```
   |
27 |   checkFlagsArray = [ "--skip=tests::cli" ];
   |   ^
```
