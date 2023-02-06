From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] python3Packages.torch: fix build with gcc 12
Date: Mon, 06 Feb 2023 09:45:27 +0000
Message-ID: <214887.c1418795704@nixpkgs.nixlore.dev>
In-Reply-To: <214887@nixpkgs.nixlore.dev>
References: <214887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214887#issuecomment-1418795704
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently clang does not recognize these flags: 
```
warning: unknown warning option '-Werror=maybe-uninitialized'; did you mean '-Werror=uninitialized'? [-Wunknown-warning-option]
```
It might be tripping over the AVX512 detection.
