From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 11 Sep 2023 22:58:14 +0000
Message-ID: <224366.c1714697175@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1714697175
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I agree the simplifications on anki side are great -- building a standalone anki-sync-server package from anki sources ought to be very simple and would get a working server without all the anki dependencies I was complaining about earlier this year.
As said previously, if this had been around when I did this work I probably wouldn't have spent so much time arguing for anki-sync-server-rs, and just packaged that instead... I have no problem using the to-be anki server package wise.

Now we're here though it's a bit of a sunk time fallacy problem: we have something working that keeps module compatibility through `services.ankisyncd`, and as I looked yesterday it really isn't much work to keep up (unlike the python implementation, since this server uses the main anki server's code it really just is a rebase -- I was able to get the new version to build in minutes); that's the main reason I wasn't worried about maintenance earlier this year, and as long as it only breaks a couple of times a year I really don't see much of a problem doing that once in a while.
(Not tested yet but I don't see why it wouldn't work -- probably would want to invest a bit of time setting up a nixos test so we don't rely on @dae's good will to reach out everytime though, and that'll take some time, but I think it's something we ought to do regardless of which server is used and the hard part is on anki side to drive a couple of syncs through the qt interface...)


Basically it boils down to a bit of my time vs. compatibility with existing setups, which we have no way of knowing how many users would be impacted (just because the old python sync server wouldn't be working with new client doesn't mean people weren't using it with older clients... I was one of them)
OTOH while it's been 4 months there haven't been a nixos release yet (this is all planned for 23.11), so while we're breaking old clients it might be better to break the old sqlite db as well...

But we really need to make sure the data itself (cards and media) is compatible otherwise it's better to do this in two steps (1/ keep data on server (nixos module config unchanged, anki-sync-server-python > anki-sync-server-rs), upgrade clients; 2/ keep clients, switch server to anki main server and resync from client to preserve data).
If data is compatible this isn't as much of a problem, but it'll still require fiddling with the nixos config and upgrading the clients at the same time for users so slightly more chance of causing a few headaches.

Since I haven't verified that I cannot say anything really, but I'm probably am too involved in this to make a fair decision anyway.
