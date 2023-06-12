From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Mon, 12 Jun 2023 19:44:08 +0000
Message-ID: <232505.c1587971773@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1587971773
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other idea which doesn't involve any locks

We add a `OnActiveSec=1s` to the `.timer` units. This causes the service to start 1s (+ `RandomizedDelaySec` which we already have) after the `.timer` is started.

We then modify the activation script to not start the services, but only the `timer`. This will cause the timer to start; and after 1 second start all the services with a randomised delay.
