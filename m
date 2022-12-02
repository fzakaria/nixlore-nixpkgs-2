From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: declarative creation of buckets/groups/policies/users (#89559)
Date: Fri, 02 Dec 2022 00:47:22 +0000
Message-ID: <164235.c1334627379@nixpkgs.nixlore.dev>
In-Reply-To: <164235@nixpkgs.nixlore.dev>
References: <164235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164235#issuecomment-1334627379
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Terraform providers ... might do a better job at thi
> 
> Terraform, by design, manages state. NixOS, by design, does not. "might" was the wrong choice of wording.

Well, I disagree because you can clearly manage state using NixOS, e.g. by managing in-tree of your NixOS configuration as simple files.
Of course, this is the poor's man state management and I do agree with the semantics of what you are saying.

Nevertheless, this situation is not necessarily one that will never change, and I do think there is a need for a spectrum of solutions, even if they are less than desirable and introduces a lot of caveats. Tools are always abused by their end-users and (system) designers have to take this possibility in account, therefore, I am not surprised to offer escape hatches.

But, this bring me to my next point.

> 
> > as we already have `ensure*` options for PostgreSQL and all.
> 
> Which I authored and deeply regret. There are a ton of problems with the `ensure*` options in the `postgres` module.
> 
> > The only reason for why I would say this PR would be a bad idea is, if it rots and never get maintained, breaking things at some point.
> 
> I'll continue my point above about the `ensure*` options in the `postgres` module: Other modules start using `ensure*` options and become dependant on them. Module authors may not realize the implications. We had a case some time back where another module ended up breaking user setups because it depended on `ensure*` options which weren't reproducible. And of course we do the damage of promoting a bad solution that most people don't end up understanding and never realize it is a problem.

I definitely see how `ensure*` options are very fragile and dangerous in fact.
At the same time, I really appreciate that the community (including you) have gone to great extents to test this, exercise it and *ensure* (no pun intended) it had the right properties to have a "good enough" level of reliability.

Therefore, as long as we can get the ~same level of reliability for a new option, I would not say "no" to another attempt.

Of course, at some point, this proliferation of `ensure*` has to stop, and we need "actual" and "proper" ways to bake state or declarative information in these modules.

But there is a long way until upstream software will support this and a lot of people including me cannot buy into Terraform-like things for many other reliability reasons and KISS principles (and I say this as someone who started a NixOps backend and was bummed by the difficulty of maintaining the world's view in sync with my Nix expression view).

> I'll summarize my position by quoting myself from above:
> 
> > This leads to configuration files which don't match the actual configuration of a machine, doesn't it? NixOS machines which are difficult to reason about aren't very good NixOS machines...

That's true and understandable, but in that case, I think we have a dire need to introduce a clear-cut separation between "well behaved NixOS machines" and "clunky NixOS machines that could be well behaved as long as this anti feature X is not broken" and let people adopt their compromise and propagate it through the whole NixOS module.

But I do agree I would like to keep these features to their bare minimum and necessary and on a very specific perimeter to avoid having them growing uncontrollably.
So we should definitely do a more meta thing about this kind of things. :)

> 
> That being said... we're both members of the community and respect each other's decisions and positions. I have stated my case and would be happy to discuss further if you think there would be value in that. If not I will at least feel satisfied that I made the argument against when someone hits the merge button. Thanks for hearing me out heart

Thank you for clarifying and having this discussion! :) I hope we did not annoy @pinpox too much, though. Apologies for this meta discussion.

My proposal would be the following: we should discuss more of this in another place, it could be RFC or it could be an issue in nixpkgs architecture team, etc.

I think I will ask for more members of the community to weigh in on that. I do have an usecase for this PR and would really love to get it, but I get your points.
