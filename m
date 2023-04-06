From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: allow versions higher than specified
Date: Thu, 06 Apr 2023 07:58:21 +0000
Message-ID: <204278.c1498644779@nixpkgs.nixlore.dev>
In-Reply-To: <204278@nixpkgs.nixlore.dev>
References: <204278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204278#issuecomment-1498644779
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how it works:
```
nix-repl> :b xcodeenv.composeXcodeWrapper { version = "14.2"; }                     

This derivation produced the following outputs:
  out -> /nix/store/n15rl9qmggnbkgb22awa61shygvhy3g9-xcode-wrapper-14.2

nix-repl> :b xcodeenv.composeXcodeWrapper { version = "14.1"; }                     
error: builder for '/nix/store/pdag7j9gxsbn41b9b43xs20pf05nzpz5-xcode-wrapper-14.1.drv' failed with exit code 1;
       last 2 log lines:
       > We require xcodebuild version: 14.1
       > Instead what was found: Xcode 14.2
       For full logs, run 'nix log /nix/store/pdag7j9gxsbn41b9b43xs20pf05nzpz5-xcode-wrapper-14.1.drv'.

nix-repl> :b xcodeenv.composeXcodeWrapper { version = "14.1"; allowHigher = true; }

This derivation produced the following outputs:
  out -> /nix/store/myiq822y8403gb05y3h54jgnryaxwrxw-xcode-wrapper-plus-14.1
```
I added the printing of current version for clarity.
