From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamin: Fix cross compiling issues
Date: Wed, 02 Sep 2020 10:17:19 +0000
Message-ID: <96903.rc481959944@nixpkgs.nixlore.dev>
In-Reply-To: <96903.rc481456242@nixpkgs.nixlore.dev>
References: <96903@nixpkgs.nixlore.dev> <96903.rc481456242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96903#discussion_r481959944
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gamin/abstract-socket-namespace-linux.patch b/pkgs/development/libraries/gamin/abstract-socket-namespace-linux.patch
> @@ -0,0 +1,70 @@
> [...]
> +-  else
> +-    exit (0);
> +-]])],
> +-              [have_abstract_sockets=yes],
> +-              [have_abstract_sockets=no])
> +-AC_LANG_POP(C)
> +-AC_MSG_RESULT($have_abstract_sockets)
> ++have_abstract_sockets=yes

Good point. I am not very familiar with the whole autotools toolschain, so I appreciate reviews like these :+1: 
The build already has `$target_os` which should be good for this case, though I cannot test it against Darwin.
