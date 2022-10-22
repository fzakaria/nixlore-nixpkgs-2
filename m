From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make escapeSystemdPath implement the correct systemd escaping algorithm
Date: Sat, 22 Oct 2022 00:48:57 +0000
Message-ID: <177273.c1287562800@nixpkgs.nixlore.dev>
In-Reply-To: <177273@nixpkgs.nixlore.dev>
References: <177273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177273#issuecomment-1287562800
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A nixosTests.simple --max-jobs 0 --eval-store auto --store ssh-ng://**** --system x86_64-linux
error: invalid regular expression ''

       at /Users/zowoq/src/nixpkgs/lib/strings.nix:540:51:

          539|       s = builtins.unsafeDiscardStringContext _s;
          540|       splits = builtins.filter builtins.isString (builtins.split (escapeRegex sep) s);
             |                                                   ^
          541|     in
(use '--show-trace' to show detailed location information)
```

Only seems to be a problem when running nixosTests remotely? Works again after reverting 3251123a779636d6883032f158ff99ebe98c0da4.
