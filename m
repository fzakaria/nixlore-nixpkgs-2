From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does system.nssModules force nscd?
Date: Mon, 10 Aug 2020 21:29:14 +0000
Message-ID: <95107.c671599471@nixpkgs.nixlore.dev>
In-Reply-To: <95107@nixpkgs.nixlore.dev>
References: <95107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95107#issuecomment-671599471
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On non-NixOS systems, applications using nss load nss modules from a shared location. This doesn't work on NixOS, as ${glibc}/lib/... is immutable.

We use nscd, and pass LD_LIBRARY_PATH to nscd to have it find other enabled nss modules.

Why don't you really want nscd?
