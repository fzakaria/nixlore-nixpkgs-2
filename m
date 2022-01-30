From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invidious: startup fails with local database due to auth failures
Date: Sun, 30 Jan 2022 07:59:42 +0000
Message-ID: <157361.c1025091085@nixpkgs.nixlore.dev>
In-Reply-To: <157361@nixpkgs.nixlore.dev>
References: <157361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157361#issuecomment-1025091085
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried it on a fresh system and could reproduce it. 

However, the dynamic user doesn’t seem to be a problem in the NixOS test, which works successfully (when intentionally making it fail it just hangs as port 3000 will never be open).

You can find my configuration here: https://git.sbruder.de/simon/nixos-config/src/branch/master/machines/yuzuru/services/invidious/default.nix Though I just discovered that a real (not dynamic) `invidious` user exists on that machine for some reason, which could be the reason for why it works on it.
