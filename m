From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Generated factorio mods
Date: Tue, 09 Jun 2020 16:40:57 +0000
Message-ID: <89799.c641425156@nixpkgs.nixlore.dev>
In-Reply-To: <89799@nixpkgs.nixlore.dev>
References: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799#issuecomment-641425156
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: I mixed up some things here. I removed the part that does not make sense.

Hi @elitak, thanks for your reply!
 
I did not know about your branch, I wrote this from scratch.

- To get sha256 in the json would be nice but I see that as a future improvement, not as a blocker. Is there any discussion (in the forums?) on this topic that I could follow up on?
- Authentication for downloads is not that much of an issue from my point of view, since factorio has a token authentication and I don't need to provide my password anymore. ~~Ideally I'd like to have pkgs.factorio.mods (and pkgs.factorio-experimental.mods), so I have to "override" only one package to add username and token. That would be a breaking change, but my guess is that nobody uses the current factorio-mods since they are pretty outdated.~~
- For the mod versions: My plan was to provide always the latest versions compatible with factorio and factorio-experimental and refresh regularly. My hope was that this way we might always get mod versions compatible to each other and for more difficult cases, provide a simple way to add own mods with a fixed mod version. Creating a mirror is really difficult, since you have to make sure that you are allowed to distribute the mods you are distributing and AFAIK they can all have their own licenses and restrictions.

My current "workflow" when playing factorio is to use services.factorio and the client syncs with the server (so I think, we don't need to be able to provide mods for the non-headless version anymore in the factorio package, but that's another story). And with the mod sync it's less of a problem to have slightly outdated versions on the server, since it's fixed automatically when connecting to the game. At least that's my current observation and hope.

I would prefer to get something merged rather sooner than later and base the flakes version on it.
