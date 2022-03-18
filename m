From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove unnecessary overrides
Date: Fri, 18 Mar 2022 17:20:32 +0000
Message-ID: <164529.c1072622939@nixpkgs.nixlore.dev>
In-Reply-To: <164529@nixpkgs.nixlore.dev>
References: <164529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164529#issuecomment-1072622939
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ysangkok We regularly update the versions of packages released to stackage or hackage on the haskell-updates branch.

Since we have working fixes for the packages currently, I recommend waiting until we automatically pull in the newest version and then drop the overrides.

My suggestion if you want to make sure this happens is, that we add assert statements to the overrides.

e.g. `memory = assert super.memory.version == 0.16.0; appendPatch ...`
with a comment `# drop overrides when assert fails`.

This way as soon as the bump automatically happens one of our routine maintainers will see the eval error and can quickly drop those overrides.
