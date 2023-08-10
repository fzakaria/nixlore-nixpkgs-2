From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Thu, 10 Aug 2023 12:31:02 +0000
Message-ID: <245394.c1673129298@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1673129298
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed you have chosen to deprecate `services` through an assertion that makes the build fail. Do you think it is better this way or do you feel like we could just be emitting a warning, so that people with old configs are not confronted with a build failure?

Yeah, was my first thought too, but there isn't something like `mkDeprecatedOptionModule`, so I decided to simply drop that. But since one already need to set `enable = true` per individual service, users can simply drop that line from their config without having to change something else. So just breaking builds isn't _that_ bad either. 
I'll try to simply deprecate it instead of removing, even if IMHO has not a lot of value.


> The major issue with secrets that are accessed by path, though, is that _nowhere_ it is written that Sourcehut services run in heavily-restricted chroots, and therefore don't have access to the filesystem. If it weren't for your NixOS configs I found on your repo (thanks for that), I would have never guessed that I had to set the `serviceConfig.BindReadOnlyPaths` just to make the secrets accessible.

Thanks for pointing that out, I totally forgot about that issue due to having it "solved" in my config. I'll fix that :+1:

> Is there any way in which we could handle secrets better? Personally, I went for an additional `srhtsec` group that owns the shared secrets, added `gitsrcht` and `metasrht` to it, then created a `/run/sourcehut/secrets` directory and instructed agenix to copy the GPG key there after decription.

Hm .. having a separate group for all (shared) secrets does sounds like a good idea, I think. Maybe even something like `srhtservice` (or `_srhtservice`?), where all separate users like `gitsrht` etc. are members?


> Lastly, something still related to the GPG key but that can be solved through documentation: Sourcehut expects keys in armored format, not binary, but this is not told anywhere.

I will update the documentation w.r.t. that when I get around to that issue. The doc is definitely lacking lots of things. 

> In the coming days, if I have time, I will try to spin up a `build` instance. I'll let you know how that goes. I haven't actually created any users, yet, so there may be hidden problems in there as well, but I don't expect any.

Thanks! If something non-obvious comes up, I happily can help you out. Also, would be good to take notes of such things, so that I can improve it or add it to the documentation, as appropriate.
