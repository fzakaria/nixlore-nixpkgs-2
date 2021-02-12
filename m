From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] cdparanoia: cleanup, fix build on powerpc
Date: Fri, 12 Feb 2021 09:18:03 +0000
Message-ID: <106413.r589284844@nixpkgs.nixlore.dev>
In-Reply-To: <106413@nixpkgs.nixlore.dev>
References: <106413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106413#pullrequestreview-589284844
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ohhh, I see what's happening here. cdparanoia is a transitive dependency of all of those packages.
Before your change the nix expression would evaluate to the same derivation but now it doesn't anymore.

Yeah that semicolon is definitely not obvious, I think it's good to change that.

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
