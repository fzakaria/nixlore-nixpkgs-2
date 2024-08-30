From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Fri, 30 Aug 2024 07:27:29 +0000
Message-ID: <256296.c2320332192@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296#issuecomment-2320332192
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please be aware the this is how bad design choices and complexity proliferate. Slippery slope and all that.
I'd much prefer that people work on solving root causes.

That said, a non-mass-rebuild solution such as https://github.com/NixOS/nix/issues/10780 is not available, and Nixpkgs can make its own choices.

Let's make sure we mitigate the impact of this workaround and make sure we actually agree, specifically:

- @domenkozar, please only store the `license`. This is about SBOM and we probably still don't want the more frequent changes to `maintainers`, `description`, etc to have to go through staging.

- @alyssais, since you are the code owner of `/lib/licenses.nix`, your work will be affected, as more changes to package licensing and/or the general licensing infrastructure will have to go through staging. Are you ok with this?
