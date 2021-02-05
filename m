From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.5.0 -> 4.6.0
Date: Fri, 05 Feb 2021 08:33:32 +0000
Message-ID: <111687.c773881191@nixpkgs.nixlore.dev>
In-Reply-To: <111687@nixpkgs.nixlore.dev>
References: <111687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111687#issuecomment-773881191
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @lechner. I've done some further digging, and the guilty commit causing the dependency cycle appears to be here: https://github.com/wolfSSL/wolfssl/commit/8be2d7690a964ed6a1cb0cbf1d42903a8d4fe7e9 It exposes the configure flags to the public interface.

On the ``--enable-distro`` option, I suggest sticking to ``--enable-all`` for nixpkgs, or alternatively, nixpkgs could use ``--enable-distro`` but then install options.h in the post-install phase. Multi-arch (the main reason for not installing options.h in the distro build, as per the source comment in ``include.am``) is not an issue for nixpkgs: as far as I am aware, different architectures of the same package lead to different derivations. It would be great if someone more familiar with how different architectures work within nixpkgs could confirm this.
