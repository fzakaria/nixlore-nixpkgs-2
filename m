From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Mon, 28 Nov 2022 18:14:35 +0000
Message-ID: <199851.c1329536595@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1329536595
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks like a simple misunderstanding of all the other infrastructure versions' relation to Quicklisp.

Do you mean lisp-packages-new loads every QL system independently, discards the QL supplied dependency info, instead lists the systems actually loaded into ASDF, and dumps that as the *real* dependency info? If that's the case then I agree with you: I misunderstood. That would certainly be an interesting and valuable approach, and it would be a cool challenge to solve this for different lisps and different target systems (packages have different dependencies depending on host OS and arch).

If, rather, lisp-packages-new just accepts the dependency info from QL, then... I don't understand what you mean here. Where's the misunderstanding?


> Like the real thing is your approach to the question of which-asd-file via deduplication. What you declare a difference is just a lack of a useful feature that can be added on top without changing your design.

I mean... yeah, when I read this sentence it almost sounds like we're disagreeing, but I completely agree with this and it was my point the whole time. Sorry for expressing myself poorly?
