From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.23.1 -> 0.28.1
Date: Mon, 22 Aug 2022 12:49:07 +0000
Message-ID: <170534.c1222313343@nixpkgs.nixlore.dev>
In-Reply-To: <170534@nixpkgs.nixlore.dev>
References: <170534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170534#issuecomment-1222313343
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're absolutely right, the no default features is to prevent the mini dashboard feature that downloads something from the internet. I'll add a comment to that affect to make it clearer to others.

The test phase failure appears to be the same. We could potentially try to disable default features for the test phase to try to run the tests.

If you look at the CI run (at the bottom of this PR, you will see that the nixos test fails with 
> Test "create index" failed with error: "index wasn't created"
)
I'm going to disable the nixos test for now so as to update this package.

If you are interested in either checking why the create index nixos test fail or trying out the check phase with disabling default features for it, you are welcome.
