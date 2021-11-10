From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Wed, 10 Nov 2021 16:55:13 +0000
Message-ID: <131891.c965542454@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-965542454
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really like how so many extra steps are required to be added to the nix expressions.

Can't we just create a "post install hook" that detects there is a standard FreeDesktop .desktop entry file installed and does the makeDarwinApplication + makeICNS magic automatically without the need to add anything into thousands of nix packages?

We already have all the necessary data in the .desktop file in structured way, there should be no reason why we would need to add the same stuff manually.

Also this process should be opt-in. So users have to specify they want this behaviour.
