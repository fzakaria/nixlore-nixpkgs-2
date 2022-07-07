From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Thu, 07 Jul 2022 21:21:06 +0000
Message-ID: <178171.c1178244600@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#issuecomment-1178244600
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shrug ...
```
$ ulimit -n
4096

$ nix-build -E 'with import <nixpkgs> {}; stdenv.mkDerivation { name = "x"; unpackPhase = "ulimit -n; exit 1"; }' 
...
131072
```
edit: possibly also a symptom of cpu overloading
