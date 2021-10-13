From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yices: 2.6.1 -> 2.6.3
Date: Wed, 13 Oct 2021 11:16:24 +0000
Message-ID: <141241.c942194458@nixpkgs.nixlore.dev>
In-Reply-To: <141241@nixpkgs.nixlore.dev>
References: <141241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141241#issuecomment-942194458
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, soname values are all wrong. I'll fix it today and add an assert to the yices.

```
$ LANG=C ls -l /nix/store/5pjsms472k6w5wsxjpb7f9zx7j79wh0r-yices-2.6.3/lib/
total 7848
-r-xr-xr-x 2 root root 5297168 Jan  1  1970 libyices.a
lrwxrwxrwx 4 root root      17 Jan  1  1970 libyices.so -> libyices.so.2.6.4
lrwxrwxrwx 4 root root      17 Jan  1  1970 libyices.so.2.6 -> libyices.so.2.6.3
-r-xr-xr-x 2 root root 2726096 Jan  1  1970 libyices.so.2.6.4
```
