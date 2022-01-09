From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Sun, 09 Jan 2022 23:58:23 +0000
Message-ID: <152160.c1008450139@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#issuecomment-1008450139
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I did the nginx config with help from @fleaz.

DynamicUser and peer based authentication seems problematic. It was working for me all while I was testing and then suddenly it failed to find the user matching the UID. Very odd.

Also we can't create the superuser multiple times, so we now touch `~/.${superUserName}_created` in the state dir. That way the superuser creation only works on the initial setup. Pretty disappointing, paperless-ng, from which I took some ideas, has a `manage_superuser` option that allows some sort of declarative management.

Learnt that we need to expose `manage.py`, to allow users to import music from the disk. Pretty disappointing workflow. Involves copying a UUID from the URL while browsing an empty library, created for the purpose of importing.

Aaaand Permissions get messy fast between funkwhale, nginx and my own user :disappointed: 

The UX of the webclient seriously needs some love. Finding things like your own libraries is annoying.

All in all this seems ready to test, I might have some local changes on my laptop still, so maybe tomorrow.
