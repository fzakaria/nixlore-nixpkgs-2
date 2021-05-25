From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Tue, 25 May 2021 08:31:07 +0000
Message-ID: <120141.c847668384@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-847668384
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### My thoughts on "choice of goals"
> Discourage the use of flakes altogether.

I'd be strongly against it because at this point flakes seem surprisingly stable and overall make life so much easier. (Admittedly, Nix 2.4 CLI feels less stable than flakes themselves :D )

> Do everything we can to prevent false expectations from developing.

Honestly, I'd expect a person using flakes to be aware that it is an experimental feature till this day - but I totally agree with it, we should prevent false expectations.

#### Micro proposal to prevent false expectations
- Rename package to something along the lines of `nixExperimental` or `nixExperimentalFlakes`
- Add a nasty warning which would just list out which `experimental-features` are enabled. Adding a flag similar to `warn-dirty = false` would be nice as well. `warn-experimental`?


In any case, I think we all can agree that flakes are here to stay and I think that improving the onboarding experience adds value to both: feedback/bugs reporting and new users attraction. Nix ecosystem already has a reputation of having a steep learning curve - I do not think that there is any reason to make users life any more difficult than it has to be
**TL;DR:** Just say the word and we will get PR's going for this :) 

#### Not related
Not related but while we are at it: 
If I recall correctly Nix minimal installation ISO does not come with git by default. It probably should be added as well :thinking:
