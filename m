From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: CRAN and BioC update
Date: Mon, 10 Jul 2023 07:10:34 +0000
Message-ID: <242029.c1628369787@nixpkgs.nixlore.dev>
In-Reply-To: <242029@nixpkgs.nixlore.dev>
References: <242029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242029#issuecomment-1628369787
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this, your memory is accurate, there used to be a step to test the evaluation of the `rPackages` tree. This step has been removed from the documentation as we restructured the updates so that evaluations are now never broken, so there is no-longer a need to check they still evaluate post-update. Note that the old test was only for evaluation and didn't build anything.

We now try to manage these large updates by ensuring hydra builds the tree (https://hydra.nixos.org/jobset/nixpkgs/r-updates) and that the tree is healthy before merging into master. This means we first merge these updates into the `r-updates` branch. I'm going to close this PR as it can't be retargeted to `r-updates` without pinging lots of people, if you want to merge this tree update could you rebase and open a new one against `r-updates`?
