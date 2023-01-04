From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Wed, 04 Jan 2023 16:41:13 +0000
Message-ID: <189582.c1371163127@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1371163127
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error:

> `justenoughlibtexpdf' from file './justenoughlibtexpdf.so': dlopen(./justenoughlibtexpdf.so, 0x0006):`

Suggests that the build assumes the dynamic library extension is `.so` and not `.dylib`. Perhaps this line does this:

https://github.com/sile-typesetter/sile/blob/2f9e06d1cd63ae17a3be39c39c74bd5161308701/Makefile.am#L172-L174
