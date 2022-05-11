From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 22:55:38 +0000
Message-ID: <172583.c1124365018@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124365018
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have another (very hacky) idea - we don't need to reimplement wordexp, we just need to recompile a version of it with `WRDE_CMDSUB` redefined as 0 instead of 4.

This means the command substitution code will return early without causing side effects - but with 0 (success), making it look like everything worked as expected - and as a consequence it will keep parsing the input string.

https://github.com/lattera/glibc/blob/895ef79e04a953cac1493863bcae29ad85657ee1/posix/wordexp.c#L890
