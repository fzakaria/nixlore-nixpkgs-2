From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add dry activation for users/groups
Date: Mon, 06 Sep 2021 13:06:39 +0000
Message-ID: <136605.r747202542@nixpkgs.nixlore.dev>
In-Reply-To: <136605@nixpkgs.nixlore.dev>
References: <136605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136605#pullrequestreview-747202542
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks okay to me. It looks like it could be a bit cleaner by taking the `is_dry` checks from the parse functions, and before any of those lines print output lines like "The plan is:" vs. "Applying:" and then changing the call sites to only call `updateFile` if we're not in dry run. What would you think about that?

**EDIT:** I think about this because it looks like it is sort of doing a "plan" phase already, so adding a dry run, I think, would not be so tricky. If I'm missing something that makes this hard ... understood :).
