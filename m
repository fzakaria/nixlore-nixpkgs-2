From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Wed, 05 Apr 2023 08:07:50 +0000
Message-ID: <224366.c1497089288@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1497089288
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone wants to try to update the python version that has a longer history I don't mind either way, but I tried a few years ago and I'm not trying again when the rust version was so easy to do -- I've set myself as maintainer to the rust package and will be happy to keep it up to date when new releases come out.
>
> Honestly I don't see the need for both the python and the rust versions of the standalone server, so I don't think we need to package both, but I think we ought to package either for the reasons given above.

I'm not sure if there is a miscommunication, but I'm not suggesting that we consider using the python version (ankicommunity/anki-sync-server) if you say it isn't being maintained and is difficult to package. I'm asking why we don't use the official built in version. Anki is already packaged for Nix, so it would be as simple as `${pkgs.anki}/bin/anki --syncserver`.

We have https://github.com/NixOS/nixpkgs/pull/221229 on the way, so wouldn't it make more sense to wait for that and use that instead as the new official version which is also maintained by the Anki team?

> Even without these bells and whistles, anki itself requires qt, plenty of node stuff, lame/mpv... while the sync server is mostly standalone with close to 0 dep. 

A 4000 line Cargo.lock suggests otherwise. It has plenty of dependencies, they just aren't top-level packages in Nix. Also, as commented above, anki is already packaged

> My server running the sync server isn't my workstation where I run the client, it doesn't make sense to have the same bundle with everything.

This feels like a bit of an apples to oranges comparison. My point is it just isn't a strong argument to say "I have dependencies A & B with solution 1, and X & Y with solution 2 and so solution 2 is better". Why though? Are dependencies A & B larger, i.e. you are concerned about disk space? Do they use more memory? What is the specific concern?

> You using this module and finding this rust server better than anki --syncserver is a plenty good argument for me.

I politely disagree. I want to reiterate that I'm not using this package anymore but I'm sure other people are and introducing a breaking change because one person "finds it better" isn't a strong argument.

On that note, the comment in the release notes says: "The config file is different, but users' database is compatible so at most a resync from clients might be needed."

So are you saying the user does not need to anything besides run resync from their Anki client? Or do they need to update their config? If we go with this solution I think the release note needs to be more explicit about what steps are needed. Which functionality is supported in this new server? Is it 100% compatible with the existing solution?
