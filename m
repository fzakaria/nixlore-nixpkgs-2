From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: add aarch64-darwin as a supportedSystem
Date: Tue, 01 Jun 2021 11:39:27 +0000
Message-ID: <124887.c852055328@nixpkgs.nixlore.dev>
In-Reply-To: <124887@nixpkgs.nixlore.dev>
References: <124887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124887#issuecomment-852055328
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am quite unhappy that this merged without a ping, and despite my objections in another PR. I think my concerns are valid, and I feel you have ignored them.

I'd like to point out that I've commented on the original PR 10 days ago and received no response. I've also mentioned on the original PR 2 days prior to merging that I've created another PR and got no response.

I feel wrongly accused of ignoring you.

> Throwing this many jobs to that architecture with such little experience of building at that scale is, I feel, a bit rude and puts me in a hard position. Doing it without ofborg evaluation time support is also quite concerning, as demonstrated by the immediate problems this PR has caused.

Could you be more specific about why this is rude? To my knowledge, we do not have established rules on where are the limits of building packages on hydra. We frequently have 100k+ jobs in the queue while the world rebuild of aarch64-darwin is 16k packages.

If ofborg evaluation is a requirement, why do we have tier 3 and tier 4 without ofborg support? I don't understand where these requirements are coming from, nor have I seen in the original issue that ofborg support is required prior to getting hydra support.

> I feel a disrespected and devalued. I would like this PR reverted for now, and I propose a separate jobset to build aarch64-darwin in the supportedSystems argument for now.

I would like to point out that "disrespected" and "devalued" are not feelings, they are accusations. 

I feel demotivated and frustrated wanting to move this work forward. 

This was meant to be a safe experiment, meaning that it can be aborted and reverted at any time. We would gain insights into how it behaves and fix the issues that potentially pop up (for example tarball job failure that I haven't anticipated).

I have thought that your concerns are around ofborg only and didn't understand ofborg is required so I went forward with hydra support once I received no response.

I share the list of concerns in https://github.com/NixOS/nixpkgs/pull/125076#issuecomment-851454708, but I don't see a separate jobset makes much of a difference (minus making sure that tarball jobset passes). However, I'm fine if we take smaller steps.

I feel sad that we got into this situation. Perhaps we can establish a set of guidelines around Hydra that would prevent this from happening again?

@grahamc are you planning to create a jobset for trunk+aarch64-darwin?
