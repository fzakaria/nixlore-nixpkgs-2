From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Wed, 05 Apr 2023 10:21:02 +0000
Message-ID: <224366.c1497254785@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1497254785
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Anki is already packaged for Nix, so it would be as simple as ${pkgs.anki}/bin/anki --syncserver.

No, as said above the user configuration is wildly different (anki itself only supports SYNC_USERx env variables with clear text password, while ankisyncd use a database where passwords are stored as hash (salted sha256). Even if that was the only difference, that'd be enough argument for me.

> A 4000 line Cargo.lock suggests otherwise. It has plenty of dependencies, they just aren't top-level packages in Nix. Also, as commented above, anki is already packaged

Yes, yes, sure I didn't word it properly. Nevermind that anki's Cargo.lock is 4849 lines (844 more than anki-sync-server-rs) and that most of it is inherited from the part of anki that are being used, let's just compare the closure size of the new anki and this anki-sync-server-rs output derivations:
```
$ nix path-info -sSh /nix/store/d32iz4ygmdzazsrmz9flpg19i7p1affp-ankisyncd-rs-1.1.0/ /nix/store/9slf7lmq0xrkkihc22ahbpkwlzq9syqk-anki-2.1.60
/nix/store/9slf7lmq0xrkkihc22ahbpkwlzq9syqk-anki-2.1.60           56.2M    1.5G
/nix/store/d32iz4ygmdzazsrmz9flpg19i7p1affp-ankisyncd-rs-1.1.0    14.4M   45.2M
```

I just tried and memory is pretty comparable (88MB for rust ankisyncd vs 84MB for the anki server after a sync), I guess it at least correctly doesn't use the bulk of the code it doesn't need at least.

But, yes, I guess it's mostly the closure size I was interested about here (most of these 1.5GB are things I don't have installed like qt6/mpv/gstreamer (why both?!)/a second version of python (wtf?)/modemmanager (now I'm sure anki needs that!). Well, that and a big bundle of hate for the anki build system that makes me want to stay away from it if I can as much as I can after the time I spent looking at it last year.

> So are you saying the user does not need to anything besides run resync from their Anki client? Or do they need to update their config? If we go with this solution I think the release note needs to be more explicit about what steps are needed. Which functionality is supported in this new server? Is it 100% compatible with the existing solution?

I tried the old module last year or so and it didn't work with any of my clients except the old 2.1.15 client, which I actually had to hack to make use my server as it doesn't have a config option for it, so I have no idea who uses it right now to be honest.
Conversely I hadn't tried that earlier, but the new server doesn't handle the old 2.1.15 client as I had feared (with all of ankisyncd-rs, recent ankisyncd python and anki --syncserver), so users of the service will need to update both together -- which is probably acceptable since we're updating anki as well. I'll update the note with this warning for people using clients in other distributions, but that's why I had originally not removed the old python version, but it'll probably need to go anyway at some point since even a simple upgrade would have the same effect...
But with that aside the db format really looks compatible all around, you'll get prompted to login again and chose which side to prioritize from sync but the same login/password works and server data is actually still usable, so it's really a minor change.
My mention of the config changing is probably irrelevant because the module takes care of that under the hood, but people who do not use the module directly probably care so I'll rephrase that a bit as well...


And I've now officially spent more time checking facts and replying here than time it took me to make this package and update the module, I guess I should have just not bothered and I can keep the module in my overlay...
