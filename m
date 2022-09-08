From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Be more careful with -idirafter and libSystem on darwin platform
Date: Thu, 08 Sep 2022 14:09:24 +0000
Message-ID: <190005.c1240770539@nixpkgs.nixlore.dev>
In-Reply-To: <190005@nixpkgs.nixlore.dev>
References: <190005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190005#issuecomment-1240770539
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. Then your answer is somewhere in the stdenv setup
```
NIX_DEBUG=7 nix-shell '<nixpkgs>' -A hello --run "true" 2>&1 | grep idirafter
```
or in the cc-wrapper
```
NIX_DEBUG=7 cc -E -v -idirafter . test.h -o /dev/null 2>&1 | grep idirafter
```
