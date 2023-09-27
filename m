From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/flakehub-push: introduce
Date: Wed, 27 Sep 2023 15:31:49 +0000
Message-ID: <257651.c1737634494@nixpkgs.nixlore.dev>
In-Reply-To: <257651@nixpkgs.nixlore.dev>
References: <257651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257651#issuecomment-1737634494
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should support any single corporate platforms in that way. Ideally we would instead have some pub sub infrastructure, that every interested party can use. This should be possible, since pushes to the nixos* branches are triggered by hydra finishing evaluations.

I think that makes sense and I agree in general. Also, though, I don't think that making a GitHub Workflow is a super special arrangement that is very exclusive: other projects could submit an action to run, too. There's a point where this actually does become a burden, and a pub-sub setup would make for a good improvement there. Is 1 action the threshold for it being a burden?

> The nixos branches are updated after completed hydra evaluations. The `-small` jobsets advance multiple times per day, the full jobsets at most once per day. Pulling two times per day sounds reasonable for me, even pulling 4, 8, 12 times per day would be fine.

Yep, we could totally improve this on our end 👍.

_(for transparency, I'm the CEO of DetSys and we make FlakeHub. I didn't ask PedroHLC to open this PR: our position was we'd like for this PR to be opened, but wanted it to be important enough where someone else cared enough to do it. I did help author the workflow since it isn't as straightforward as we'd like.)_
