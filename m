From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically mark packages broken
Date: Thu, 04 Aug 2022 18:36:39 +0000
Message-ID: <185049.c1205628378@nixpkgs.nixlore.dev>
In-Reply-To: <185049@nixpkgs.nixlore.dev>
References: <185049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185049#issuecomment-1205628378
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, what should we do in the rare cases where the package can build locally, but fails to build in hydra for whatever reason. For example, `python3Packages.pygls` builds fine locally on Darwin, but fails in hydra: https://hydra.nixos.org/build/186162604/nixlog/1. I'm not quite sure how to fix this 😕.

Maybe it makes sense to set `hydraPlatforms  = [ ];` for those? Or at least disable hydra builds for the platforms it's broken for only on hydra? Of course it would be better to fix them but I guess sometimes that's not feasible.
