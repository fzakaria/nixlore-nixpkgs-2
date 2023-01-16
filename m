From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.9.13 -> 2.9.15
Date: Mon, 16 Jan 2023 21:02:20 +0000
Message-ID: <210514.c1384545064@nixpkgs.nixlore.dev>
In-Reply-To: <210514@nixpkgs.nixlore.dev>
References: <210514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210514#issuecomment-1384545064
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> prompt-toolkit override is at version `3.0.36`. Requires a bump according to instruction in this package. https://pypi.org/project/prompt-toolkit/

@superherointj Hello. Thanks for the review!

However we cannot upgrade prompt-toolkit on the awscli2 package because of a breaking change in this dependency:

See https://github.com/aws/aws-cli/commit/45551f17edac906609aaa61a41f0ffb02806010a

> prompt-toolkit changed an interface in 3.0.29 breaking the
CLI. Specifically they made classes into context managers that weren't
before.

That's why we still need that override and stick to prompt-toolkit v3.0.28 which is the last compatible version with the awscli2 package.
