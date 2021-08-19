From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Man page for iostat broken
Date: Thu, 19 Aug 2021 20:08:02 +0000
Message-ID: <134805.c902207706@nixpkgs.nixlore.dev>
In-Reply-To: <134805@nixpkgs.nixlore.dev>
References: <134805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134805#issuecomment-902207706
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, simple workaround is to add
```
dontGzipMan = true;
```
to `sysstat` Nix expression, but it would probably be more useful to update `compress-man-pages.sh` hook not to compress `.xz` files. I'll post a PR for that in a while.
