From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move user-defined -idirafter to the end of args
Date: Wed, 28 Sep 2022 20:27:45 +0000
Message-ID: <191903.c1261429638@nixpkgs.nixlore.dev>
In-Reply-To: <191903@nixpkgs.nixlore.dev>
References: <191903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191903#issuecomment-1261429638
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to implement solution I described above and now I cannot compile `glibc`. We cannot just pull `libc-cflags` (which contains `-idirafter` with libc include dirs) and put it into `extraBefore`: `crt1-cflags`, `libc-cflags`, `cc-cflags` must remain in specific order:
https://github.com/NixOS/nixpkgs/blob/0446732359536566de33d8893bd4c682174e31e2/pkgs/build-support/cc-wrapper/add-flags.sh#L36-L41

So the only solution is to collect all user-defined `-idirafter` and put them into end of `extraAfter`, which is already implemented in PR.
