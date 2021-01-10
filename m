From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: build Arc from source
Date: Sun, 10 Jan 2021 04:28:59 +0000
Message-ID: <108274.c757413282@nixpkgs.nixlore.dev>
In-Reply-To: <108274@nixpkgs.nixlore.dev>
References: <108274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108274#issuecomment-757413282
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can now build both libarc64.so (via the jnigenBuild task) and libsdl-arc64.so (as before via the sdlnatives task) on x86_64-linux and inject them into the downloaded maven deps before starting the build. This should also make some of the LD_LIBRARY_PATH hacks unnecessary, since libarc64.so now has the correct rpath with alsaLib and so on.
However, porting this to aarch64 will be a bit more difficult: Upstream has some hard-coded compiler flags that can not work with aarch64.
