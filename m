From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Steam native remove
Date: Tue, 15 Mar 2022 09:32:10 +0000
Message-ID: <161997.c1067754458@nixpkgs.nixlore.dev>
In-Reply-To: <161997@nixpkgs.nixlore.dev>
References: <161997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161997#issuecomment-1067754458
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `networkmanager098` -- I faintly remember it was needed for Steam itself. If we drop native Steam Runtime support, it's most definitely not needed.

I'd say we should try to keep the same packages as exposed by Steam Runtime. As it's a de facto standard for games runtime right now, this would improve chances that games from GOG and other platforms run smoothly. I don't expect anything to want old NetworkManager version specifically, but I would leave most other libraries intact.

Regarding `fhs-run` -- yes, that's a fine name! We could mention in the documentation that `steam-run` is non-free, and `fhs-run` is the default way to go. I'm also not sure our packaged Steam Runtime (and by extent `steam-run`) will be here for long (see discussion in https://github.com/ValveSoftware/Dota-2/issues/2018), but that's out of scope.
