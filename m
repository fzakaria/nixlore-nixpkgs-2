From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lispPackages.magicl: init at v0.9.1
Date: Fri, 19 Nov 2021 10:13:16 +0000
Message-ID: <146527.c973934937@nixpkgs.nixlore.dev>
In-Reply-To: <146527@nixpkgs.nixlore.dev>
References: <146527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146527#issuecomment-973934937
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I see the real problem now. It's not that the Fortran file is being compiled at load-time, but that it's being compiled into the same directory as the source file (i.e. a read-only `/nix/store` directory) instead of `~/.cache/common-lisp/...` like Lisp source files would be.

I'm searching for the code that manages this aspect of the build now but it's elusive to me yet.
