From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amaranth{,-soc,-boards}: update and rename from nmigen, glasgow: unstable-2021-03-02 -> unstable-2021-12-12
Date: Tue, 11 Jan 2022 19:57:01 +0000
Message-ID: <153163.c1010312180@nixpkgs.nixlore.dev>
In-Reply-To: <153163@nixpkgs.nixlore.dev>
References: <153163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153163#issuecomment-1010312180
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed four out of the five commits on this branch directly to `master`, but I intentionally have not pushed the commit containing the `throw` aliases to `all-packages.nix` for nmigen, AKA e5fb34c7dffa60e07dcc3fc869da9193fef076a5. No aliases will be added, either. It does mean that downstream users will get an evaluation error rather than a message. That's just life sometimes. To be clear this is directly in line with the wishes expressed in [this comment](https://github.com/NixOS/nixpkgs/pull/153163#issuecomment-1008716691). The author has made it *repeatedly* clear here and elsewhere that they don't want these mixed up and they believe the name "nmigen" to be under their control, and has repeatedly made allusions to the situation surrounding it being a dangerous legal quagmire of some sorts with no limit to who they will drag into it. It is not arbitrary; I'm merely granting the authors' literal wish.

I see no reason to entertain any assumptions like "Well, I'm not a lawyer, but IMO I think it's fine" when I have no reason to believe there's any amicable solution that won't result in more shitposting here down the line; it would have already occurred. More generally when people conveniently drop by to make vague allusions to lawyers over the wordsmithing of an error message 15 people on earth might see &mdash; I'm not actually inclined to believe we share any side. There's no reason to prostrate or sit around and speculate, all to appease some dispute with terms only someone else is privy to, when the answer is quite simple: just wash our hands of it. Is that annoying for some downstream consumers? Maybe. Is it better for the health of Nixpkgs and everyone involved? Yes, and that is more valuable. In fact I'm actually more inclined to ensure `nmigen` never returns to the upstream package set again, in any form whatsoever, considering my only experience with its one-and-only owner has literally always been a waste of my time.

(And before anyone asks me about it, what useful error message can we even write if any mention of amaranth is met with "ask your lawyer" or some future complaints in another comment on another bug *again*? What, write `throw = "nmigen has been removed, there's an alternative package that literally everyone has migrated to you can use but that we can't name for reasons, maybe try google?";` You might as well just write `throw "Went to the farm";` and save yourself 25 words or whatever, but it's not even worth it.)

Given all this, I consider this issue and #140015 now closed as a result of this, and I see no reason to take any further input on the matter. And I'm more than happy to take responsibility for any fallout from that decision, and either clean it up or address it directly &mdash; as usual. Anyone suffering e.g. evaluation errors from this decision can either contact me or be referred to this ticket in the future; the solutions are all relatively straightforward (pin your nixpkgs version, write an expression yourself, or migrate to amaranth.)

---

As a side note, I have also added myself as a maintainer to the glasgow and amaranth packages. As Emily herself noted she isn't gone but mostly dormant; my own pace has slowed down but I do have a keen interest on keeping all the EDA tools up to date, this is just another set and otherwise has nobody to maintain it. I'll also have a Glasgow coming one of these days, so I actually will be a direct user anyway...
