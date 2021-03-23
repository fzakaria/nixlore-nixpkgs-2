From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine update: 6.3 -> 6.4
Date: Tue, 23 Mar 2021 00:00:30 +0000
Message-ID: <117120.c804480024@nixpkgs.nixlore.dev>
In-Reply-To: <117120@nixpkgs.nixlore.dev>
References: <117120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117120#issuecomment-804480024
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Mar 21, 2021 at 02:14:38PM -0700, Dmitry Kalinkin wrote:

> @veprbl commented on this pull request.
> 
> > @@ -44,7 +44,7 @@
>    sdlSupport ? false,
>    faudioSupport ? false,
>    vkd3dSupport ? false,
> -  mingwSupport ? false,
> +  mingwSupport ? wineRelease != "stable",
> 
> Could we clarify why only to enable this on staging/unstable but not stable?
> 

Is a relative new stuff, we got it in nixos few releases before 6.0
happens, and I think enable it for unstable+staging worth to be a new
default. But not for older releases.

It explain why I do `wineRelease != "stable"` (so it should work for
staging and unstable, but not stable)
