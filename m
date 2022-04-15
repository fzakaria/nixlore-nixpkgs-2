From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Fri, 15 Apr 2022 12:16:42 +0000
Message-ID: <155655.c1100071221@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1100071221
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Really what I'm trying to say here is that /run/opengl-driver and /run/current-system/sw/lib/locale/locale-archive are hacks that violate the spirit of Nix (hermeticism) and we should avoid making that problem bigger. 

This is not only a philosophical issue: the /run/opengl-driver impurity is already making debugging OpenGL errors in Nixpkgs a nightmare. Just look at this issue: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-597083062. There's also the fact that `nixGL` is mandatory on non-NixOS and most users don't know about it.

I dread the thought of this sort of situation extending to all programs through glibc. I understand that using a daemon just to discover a bunch of shared objects is a waste of resources and that the nscd DNS caching is a problem, but introducing another impurity is a strictly worse one.
