From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: wayland reports window protocol reports "wayland" instead of "wayland/drm"
Date: Tue, 02 Feb 2021 22:10:02 +0000
Message-ID: <111520.c772038304@nixpkgs.nixlore.dev>
In-Reply-To: <111520@nixpkgs.nixlore.dev>
References: <111520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111520#issuecomment-772038304
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an upstream regression. On a clean profile I can obtain `wayland/drm`. Despite not having any settings explicitly set for Wayland related stuff in my Firefox preferences, something I have set seems to causes Firefox report `wayland`.

I took a guess and reset `layers.acceleration.force-enabled` and ended up getting `wayland/drm` on my day-to-day profile. I did some quick testing and found whenever I set `MOZ_WEBRENDER=1` or `MOZ_ACCELERATED=1`, Firefox returns back to reporting just `wayland` too.
