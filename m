From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move user-defined -idirafter to the end of args
Date: Mon, 26 Sep 2022 16:25:07 +0000
Message-ID: <191903.c1258305491@nixpkgs.nixlore.dev>
In-Reply-To: <191903@nixpkgs.nixlore.dev>
References: <191903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191903#issuecomment-1258305491
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, unfortunately not. We need to move all `-idirafter` flags from `params` to end of `extraAfter`. Changing order in `NIX_CFLAGS_COMPILE_@suffixSalt@` will just move them inside `extraAfter` environment variable.

But I just realized that maybe it would be good idea to move `-idirafter` with libc include paths to separate variable and put it to `extraBefore`, that will make `while (( $n < $N )); do` unnecessary and source code will look better.
