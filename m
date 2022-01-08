From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Sat, 08 Jan 2022 04:39:12 +0000
Message-ID: <152160.c1007884440@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#issuecomment-1007884440
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I got all services to run their respective executable and not instacrash, primarily by pinning two dependencies and iterating on a simple nixos test that requires them.

I also removed the frontend from the package output and only expose it via `funkwhale.frontend` now, which can be neatly referenced in the nginx vhosts `root`.

The module options are working quite nicely already. I have to test out what happens when the superuser information gets changed, since the setup script will call `createsuperuser` again.

One thing about the nixos test bugs me: The server component tries to connect somewhere, I don't yet know where, and I wonder if we want to patch that out :)

That's all for tonight.
