From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.15 -> 2.1.40 (fixes #112849) [DRAFT for others to pick up]
Date: Sat, 27 Nov 2021 03:24:53 +0000
Message-ID: <112921.c980494096@nixpkgs.nixlore.dev>
In-Reply-To: <112921@nixpkgs.nixlore.dev>
References: <112921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112921#issuecomment-980494096
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samm81 hello, thank you for notifying me!
I put my node temporarily offline because of power and money conservation, sorry, I didn't think about the patch!
In any case, I put an updated patch at the following [gist](https://gist.github.com/nessdoor/beb96090f4a0cb246c5e067731333958). It's against the upstream release 1.47.

While I'm at it, a quick update: unfortunately, I was unable to make it run under the system Nix builder. I had to take away the handy recursive Nix invocations, but something broke in the resulting environment.
I was lazily waiting for the Nix release as to have 2.4 available in unstable, so that I could try and run the daemon with the experimental recursive invocation support enabled, but now that I think about it, I can have that already with the current unstable. Will try over the weekend.

Anyway, after applying the patch, be sure to edit the store paths inside `nix/rules_nodejs.patch` as to reflect the hashes in _your_ Nix store. Not very reproducible, but should get you going. I've been daily-driving the resulting Anki for 2 months now (sigh, I am awful), and I can't see any issue with it.
