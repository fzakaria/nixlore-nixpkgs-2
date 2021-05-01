From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] nvidia-x11: 455.38 -> 455.45.01 and stable marked broken with kernel >= 5.11
Date: Sat, 01 May 2021 04:56:07 +0000
Message-ID: <120972.c830538201@nixpkgs.nixlore.dev>
In-Reply-To: <120972@nixpkgs.nixlore.dev>
References: <120972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120972#issuecomment-830538201
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To follow up, I managed to stumble upon this today which might change how we want to handle this.
> 
> https://nvidia.custhelp.com/app/answers/detail/a_id/5172
> 
> I think the problem here is 455 was a latest features (aka `beta` in my opinion at least) driver being used for the `stable` expression. Since they have a new latest features major release, 465, they didn't backport a fix for 455 is my guess. Since legacy drivers were impacted too, I would expect 455 to be impacted.
> 
> I am thinking two potential routes we can go with this for addressing the CVEs in question.
> 
> 1. Backport 20.09 to the latest feature release with the patch and then address the `stable` vs `beta` expression concern in `master`.
> 2. Address the `stable` vs `beta` concern in `master` and then backport that into 20.09.
> 
> https://www.nvidia.com/en-us/drivers/unix/

Looks like PR #121166 resolved my concerns about `stable` vs `beta`. I guess the question remains what to backport to 20.09 given the security concern.
