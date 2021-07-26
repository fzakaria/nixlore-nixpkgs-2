From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake/setup-hook.sh: Don't skip build-RPATH
Date: Mon, 26 Jul 2021 19:17:23 +0000
Message-ID: <108496.c886960953@nixpkgs.nixlore.dev>
In-Reply-To: <108496@nixpkgs.nixlore.dev>
References: <108496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-886960953
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ttuegel You once tried to drop the SKIP_BUILD_RPATH in 8ec5adc953d6bbabbe62d7f7229f146202704e53, which had to be reverted in d5d4606190fc951b421e2bbd47585b99c46bf6bf because of a broken Darwin stdenv.
I'd like to try again to get rid of it since it's somewhat of an inconvenience that by default tests in cmake builds don't work unless you set LD_LIBRARY_PATH or disable the SKIP_BUILD_RPATH.

I tried nixpkgs-review on this, but it requires downloading 128GB of stuff, so I just rebuilt the projects on a best effort basis and everything seems to work fine on x86_64-linux.
