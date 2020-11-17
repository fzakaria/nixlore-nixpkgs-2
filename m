From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Tue, 17 Nov 2020 14:52:43 +0000
Message-ID: <102503.c728980034@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#issuecomment-728980034
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per discussion on Discourse, there seems to be an issue with setting the appropriate dynamic linker. @Ericson2314 is there some way we could do the following two commands to set the dynamic linker?

```
# copied from the default wrapper script since there's no way to
# set this :-(
echo "/lib/ld-linux-armhf.so.3" >$out/nix-support/dynamic-linker
echo "-dynamic-linker /lib/ld-linux-armhf.so.3" > $out/nix-support/libc-ldflags-before
```
