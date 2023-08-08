From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin segmentation fault
Date: Tue, 08 Aug 2023 23:00:16 +0000
Message-ID: <146401.c1670423800@nixpkgs.nixlore.dev>
In-Reply-To: <146401@nixpkgs.nixlore.dev>
References: <146401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146401#issuecomment-1670423800
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lillecarl Thank you for the ping. I don't get this issue myself but looks like quite a few people are affected.

I've actually looked a bit into the malloc stuff in Firefox a while ago and it seems that providing a different allocator via `LD_PRELOAD` doesn't even (fully) work because Firefox statically links jemalloc (see [bugzilla](https://bugzilla.mozilla.org/show_bug.cgi?id=1668674)). The only way around this is building Firefox with `--disable-jemalloc` and Tor Browser's official builds don't do this.

I think it would actually be best just to remove the `useHardenedMalloc` option altogether.
