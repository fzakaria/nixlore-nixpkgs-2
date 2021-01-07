From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libplacebo-2.72.2 fails to build due to glslang / path issue
Date: Thu, 07 Jan 2021 21:50:57 +0000
Message-ID: <108723.c756407688@nixpkgs.nixlore.dev>
In-Reply-To: <108723@nixpkgs.nixlore.dev>
References: <108723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108723#issuecomment-756407688
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report!
This is a regression from 31bd59648f93f511429585f4345bd073137fdcbd. Seems like `glslang` broke something [again](https://github.com/KhronosGroup/glslang/issues/1959)... :o I didn't find any existing upstream issues/patches so far.

~~Edit: Not sure yet what changed. `include/glslang/SPIRV/GlslangToSpv.h` is still there. `-I/usr/include/glslang` seems like the problem, no idea where that comes from (maybe the pkg-config file is broken - but the diff looks fine).~~
