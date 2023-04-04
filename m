From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Tue, 04 Apr 2023 10:53:32 +0000
Message-ID: <224366.c1495759532@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1495759532
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that this is just a wrapper above the sync server code in anki itself -- the build here takes the anki sources and applies the patch in the anki-sync-server-rs which basically just makes functions accessible from outside, and then use it with a few bells and whistles.
(The server in anki still has the compat protocol at this point, but for example the sync server in anki itself requires hardcoding the users/passwords in env vars before startup, but ankisyncd (both versions) have a sqlite database with user names and hash. This is both more flexible (don't need a restart to add/modify users) and secure (don't need plain passwords))

Even without these bells and whistles, anki itself requires qt, plenty of node stuff, lame/mpv... while the sync server is mostly standalone with close to 0 dep. My server running the sync server isn't my workstation where I run the client, it doesn't make sense to have the same bundle with everything.


Honestly I don't see the need for both the python and the rust versions of the standalone server, so I don't think we need to package both, but I think we ought to package either for the reasons given above.

Given the database itself are compatible between the two so we can always switch (I've just switched from a recent python ankisyncd installed from pip to this rust package myself last week) as long as we switch the config as well, so we're not locking ourselves in anything either and we can just say ok let's go back to python later if the rust port dies; but at this point the rust server seems easier to maintain for us so I also don't see a reason not to use it given our python ankisyncd is obsolete (doesn't currently work with ankidroid nor my semi-oldish 2.1.54 on this laptop, so there's been another breakage before that 2.1.57+ link)
If someone wants to try to update the python version that has a longer history I don't mind either way, but I tried a few years ago and I'm not trying again when the rust version was so easy to do -- I've set myself as maintainer to the rust package and will be happy to keep it up to date when new releases come out.
