From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add ensureUsers option
Date: Wed, 16 Aug 2023 08:59:36 +0000
Message-ID: <248334.c1680227149@nixpkgs.nixlore.dev>
In-Reply-To: <248334@nixpkgs.nixlore.dev>
References: <248334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248334#issuecomment-1680227149
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this argument somehow also applies to the current implementation of nextcloud.config.adminuser and nextcloud.config.adminpasswordFile.

Yeah, that's precisely what I meant with "necessary evil" in my previous comment ;-)
You have to create an admin user on setup, that's why it exists.

I don't even see any value in this "feature": after the initial setup, the declaration of additional users is effectively worthless. As soon as such a user touches their email, the data in your deployment is outdated with no way to fix it (well, except for manual fixing up the deployment, but none of that will have any effect on the system you're deploying).

> Being able to add additional users is helpful with bootstrapping test and dev environments using the NixOS Nextcloud module :)

OK, if that's the only motivation behind that, then let's close this right away, please. NixOS isn't tooling to bootstrap dev environments, but a Linux distribution with modules that are supposed to be used in production. By the same argument we could enable XDebug by default in Nextcloud because it makes dev work way easier.

For dev-only features, nothing stops you to write your own module for the nice interface. You can even add options from outside into `services.nextcloud` (and even into submodules). Just put the `occ`-commands into a service that gets executed after `nextcloud-setup.service` has started up and that's it.
