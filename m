From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mysql80
Date: Fri, 21 Apr 2023 00:28:52 +0000
Message-ID: <226673.c1517094177@nixpkgs.nixlore.dev>
In-Reply-To: <226673@nixpkgs.nixlore.dev>
References: <226673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226673#issuecomment-1517094177
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've briefly looked into this and it seems that mysql configure does something strange, it preprocesses its headers that include standard C headers with `gcc -nostdinc` (to do an ABI check). (Another strange thing is that some of the included headers are C++ only since they do `#include <cstdint>`, but the compiler used is `gcc`, not `g++`, and it fails to process these headers if I remove `-nostdinc` from the call.)

I am not sure that I will resolve this in a timely manner, but probably this can be worked around with gcc10StdenvCompat.

The latest revision of nixpkgs before the break is 930839445bb9a89c392eb73a0498e896c2ddc01b
