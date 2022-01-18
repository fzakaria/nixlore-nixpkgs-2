From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-mainline: 844 -> 882
Date: Tue, 18 Jan 2022 19:17:48 +0000
Message-ID: <155091.c1015743132@nixpkgs.nixlore.dev>
In-Reply-To: <155091@nixpkgs.nixlore.dev>
References: <155091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155091#issuecomment-1015743132
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that it seems it needs features from SDL2 2.0.18, but the version in nixpkgs is stuck at 2.0.14. See https://github.com/NixOS/nixpkgs/pull/136166.

Looking at upstream pineapple, their [`externals/SDL`](https://github.com/pineappleEA/pineapple-src/blob/EA-2413/externals/SDL/configure.ac#L25) should be updated enough, not sure why it isn't working. I quickly tried the `-DYUZU_USE_EXTERNAL_SDL` and `-DYUZU_USE_BUNDLED_SDL2` CMake flags but wasn't able to get it working. 

I think as soon as the PR linked above is merged, this shouldn't be an issue anymore. I can't really test that to make sure though, as my computer would take several years compiling SDL.
