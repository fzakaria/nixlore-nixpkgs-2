From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New reproducibility NIX_CFLAGS_COMPILE breaks ccache caching
Date: Sat, 15 Apr 2023 12:49:17 +0000
Message-ID: <109033.c1509788696@nixpkgs.nixlore.dev>
In-Reply-To: <109033@nixpkgs.nixlore.dev>
References: <109033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109033#issuecomment-1509788696
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has added support for the flag. https://github.com/ccache/ccache/pull/1168

You need explicitly enable it via `sloppiness = random_seed` in the ccache config file though.

Given that we enable it for all packages by default, perhaps ccacheStdenv should enable it by default too.
