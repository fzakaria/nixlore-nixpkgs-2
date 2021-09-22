From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 16:34:58 +0000
Message-ID: <138178.c925094847@nixpkgs.nixlore.dev>
In-Reply-To: <138178@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-925094847
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > To be pedantic the entire interface is completely ABI stable because is relies only
> > on dlopen/dlsym and falls back to returning internal errors (NETDB_INTERNAL) if
> > specific required symbols can't be found in the service DSO that is being searched.
> > Generally this triggers the higher level NSS code to move on to the next service and
> > the error from the _last_ service in the chain is reported to the caller.

Has this statement tested with third-party non-glibc nss modules?
