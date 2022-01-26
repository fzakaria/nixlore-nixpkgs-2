From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: 2019.11.22 -> 2022.01.21
Date: Wed, 26 Jan 2022 17:40:18 +0000
Message-ID: <155725.c1022434617@nixpkgs.nixlore.dev>
In-Reply-To: <155725@nixpkgs.nixlore.dev>
References: <155725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155725#issuecomment-1022434617
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks the libvlc build. How was this tested? Why was this backported?

I was just affected by this while trying to upgrade because of pwnkit CVE-2021-4034 (PR:  #156750 )

I found some clues in the [commit](https://github.com/NixOS/nixpkgs/pull/155725/commits/ca07883f10fc464d5dd877defb72b9dd436af3ca#diff-e0d4a136479523bc5cfaf6a3bf53dcdb52dd51911f7fbaf199a0136e8e49371fR191) and the [linked issue](https://code.videolan.org/videolan/vlc/-/issues/25473):

> Ipv6 support has been added to live 555 in version 2021.02.11 and vlc 3.0.12 (and vlc 4) fail to build with this error :

So I think because newer versions of vlc don't build without these patches?

Maybe I'm skimming too quickly, but perhaps one of the concerns on that bug was correct:

> Dominic108 @Dominic108 · 9 months ago
>
> In Ubuntu, -lssl and -lcrypto both come in the libssl-dev package for openssl. However, in a second thought, I am not sure adding -lssl and -lcrypto directly in Makefile.am is the most robust way to proceed. - [source](https://code.videolan.org/videolan/vlc/-/issues/25473#note_260446)
