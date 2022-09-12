From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Mon, 12 Sep 2022 19:47:26 +0000
Message-ID: <183072.c1244284832@nixpkgs.nixlore.dev>
In-Reply-To: <183072@nixpkgs.nixlore.dev>
References: <183072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183072#issuecomment-1244284832
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, `unionOfDisjoint` is where the loud warning comes from?

Yes.

> Does this mean it'll give a single warning for the first job in the intersection that Hydra tries to evaluate, or does Hydra not stop anyway?

OfBorg will block the merge by failing CI.

But yes, if for some reason we stop using OfBorg, the second line of defense is Hydra, which will fail any build in which evaluation touches an attr in the intersection (which is supposed to be empty) of the two attribute sets.

I'm investigating your previous comment.
