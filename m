From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Mon, 03 May 2021 22:08:10 +0000
Message-ID: <120940.c831565904@nixpkgs.nixlore.dev>
In-Reply-To: <120940@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#issuecomment-831565904
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As Gabriel mentions, my understanding is that, while the `network-online` target doesn't ensure that you necessarily have an internet connection, the inverse (excluding exceptions like your intentional disabling of it) *is* true. When `network-online` is down you can fundamentally assume that you have no internet connection.

By this argument, any time that `self-deploy` runs when `network-online` is down on a system where `network-online` isn't specifically disabled is ensured to fail. It seems like by removing it we'd be specifically optimizing for a case that will near 100% of the time produce a failed run (unless the network comes up between the service starting and the fetch, and this is quite unlikely IMO, since it's near the first thing `self-deploy` does).
