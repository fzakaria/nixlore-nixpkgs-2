From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Thu, 25 Aug 2022 01:23:00 +0000
Message-ID: <183051.c1226663997@nixpkgs.nixlore.dev>
In-Reply-To: <183051@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#issuecomment-1226663997
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I skimmed over the breakages. Many seem to be caused by the following:

Thanks for digging into these failures @mcwitt! 
* `tree_multimap` issues (affecting chex, jmp): I'm ok letting these slide for now as long as someone promises to come back and do the necessary upgrades after this PR is merged.
* distrax: appears to be a pre-existing failure on master: https://hydra.nixos.org/build/188060343
* tensorflow-datasets: this is an existing failures on master: https://github.com/samuela/nixpkgs-upkeep/runs/8006479894?check_suite_focus=true

> Unfortunately rebasing with https://github.com/NixOS/nixpkgs/pull/184395 merged hasn't magically fixed the darwin build.

Just to confirm: @mcwitt are you building on x86_64-darwin?
