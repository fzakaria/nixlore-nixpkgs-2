From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Wed, 02 Aug 2023 09:19:37 +0000
Message-ID: <243867.c1661847336@nixpkgs.nixlore.dev>
In-Reply-To: <243867@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#issuecomment-1661847336
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Pretty sure the only thing this can be is the switch from `makeWrapper` to `makeBinaryWrapper`, probably something to do with how owncast tries to find `ffmpeg` (by running `which`....) Will revert back to `makeWrapper` and see if that resolves it.~

Nope, it's because `which` and `bash` got removed from the wrapper path. Whoops.
