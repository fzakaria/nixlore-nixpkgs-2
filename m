From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/workflows/format-comment: init
Date: Sat, 01 May 2021 11:04:32 +0000
Message-ID: <121379.c830613625@nixpkgs.nixlore.dev>
In-Reply-To: <121379@nixpkgs.nixlore.dev>
References: <121379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121379#issuecomment-830613625
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I wasn't expecting that we'd end up with another /command action so soon.

Originally I wanted to add an action that pushes a format commit if it isn't properly formatted, but this seemed like the less intrusive option. I'm still open to suggestions for other approaches tho!

> It won't run automatically after the /format action pushes as it would be from the default github actions token which won't start another action (the other PR actions wouldn't run either). It would need to use the same close/reopen hack from the rebase action or switch to another token which I'm planning to do as part of the rewrite.

This shouldn't alter the semantics, so _if_ we trust nixpkgs-fmt enough that wouldn't be necessary. Whether we do is something that's above my pay grade.

> (would also cut down on GHA CI usage as the currently each command would run it's own CI job for a few seconds on every comment)

Oh hmm, I assumed the `if` prevented that. Are we currently running into those limits? 

> I'm planning to rewrite the rebase action to use repo dispatch via another action. 

Give me a ping when you do, I'll see if I can rewrite this based on that.
