From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.postgresql: fix build
Date: Mon, 08 May 2023 20:54:52 +0000
Message-ID: <228349.c1539035715@nixpkgs.nixlore.dev>
In-Reply-To: <228349@nixpkgs.nixlore.dev>
References: <228349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228349#issuecomment-1539035715
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're completely right, this would change the behavior on darwin in an unwanted way.

Also looking at the description of this patch more closely, we can do something better than this in Nix: The issue is the `locale` binary from the environment mismatching with what the libc that postgres was compiled against supports. We should simply patch postgres to use the locale binary from an absolute path.
This would also solve the issue of a glibc postgres binary running on a musl system and vice versa.

However this is more difficult because on Mac OS the locale binary is not actually available in the nix store, but only in the impure environment in /usr/bin/locale :/

I will try to come up with something.
