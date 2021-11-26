From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/*: add trivial defaultText to options where applicable
Date: Fri, 26 Nov 2021 01:00:27 +0000
Message-ID: <147441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147441
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"trivial" here means "can just copy the expression, add quotes and it's useful". this mostly means that the default expressions given don't use shortcuts like the ubiquitous `cfg = config.${our module name}`, runs data through a function not in the default expression, or just anything that can't be read in isolation without knowing the context.

working towards caching most of the option documentation to improve build times. this change might speed up the build a little already, but further changes that improve this even more are upcoming.

we have a good few more commits that add defaultTexts to the remaining options that use `cfg` shortcuts in their defaults or more complicated expressions, will open a PR with those once this is merged (unless there's wishes to include those changes here). after that we'll probably have some more changes (based on #147265) that make most of the option docs for nixos/modules cacheable.

<del>one commit per module by request of @samueldr :)</del>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147441
base-commit: f533abd4fbdf98caacc319839977430290e82e90
