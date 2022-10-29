From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sat, 29 Oct 2022 18:16:42 +0000
Message-ID: <191768.c1295925081@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1295925081
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but between dropping whole sections of previously-supported configuration without a migration strategy (e.g., `extraOptions`)

Correct me if I'm wrong, but I think the `settings` pattern is already a migration strategy? Everything that you could stuff into `extraOptions`, you can stuff into `settings`, because `extraOptions` is just a different way of providing the same settings. 
Perhaps an example would help. Personally, I think the bigger problem is the fact that not every setting even worked properly.

> and the bug with nested configuration in INI generation

Yeah, that was... bad. I didn't even consider that INI might not support nested attrs, nor do I think that many people thought that it wouldn't. The misleading warning certainly doesn't help either.
Since then, I fixed the warning, so it should be better. The main problem persists, though. I opened an issue to track the progress on that: #197598, and I also tried to fix it myself, but no luck so far.

> personally, I don't think this PR should have been merged as-is

I agree. There was quite a number of bugs (and there still are bugs, and pretty nasty ones that can't be fixed easily, like the fact that there's no more documentation, yikes). I've put in effort to fix them ASAP, but the damage is already done. I hope I've done as good of a job of salvaging the situation as I think I did, though.

Frankly, I'm unsure of how to handle the situation better next time. Doing more reviews would certainly help, but the scope of the PR is pretty gigantic, so people aren't too keen on doing that (can you blame them?). The manual and automatic testing that I've done didn't prevent the problems from leaking (once again, due to the gigantic scope). I'm also unsure if doing it in multiple PRs would help: the starting point looked very different from what we ended up with, the fact that I could edit the history freely helped a lot.
