From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Sun, 02 Jul 2023 22:24:18 +0000
Message-ID: <239722.c1616870173@nixpkgs.nixlore.dev>
In-Reply-To: <239722@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1616870173
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pennae are you fine in only providing the `allUnique` function?

not so much. almost all other sort-like list operations have a generic variant (the notable exception being `naturalSort`, which is explicitly specific about what that means), and hard-coding `lessThan` into the sort does nothing useful on its own--it only (unnecessarily) limits which lists the function can work on.

> the `allUniqueBy` seems unclear. shure we could filter things, but maybe its better to to this beforehand as it becomes more clear.

not sure how filtering even figures here. `allByUnique` just doesn't hard-code the sort predicate?
