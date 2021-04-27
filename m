From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatically formatting nixpkgs
Date: Tue, 27 Apr 2021 08:05:38 +0000
Message-ID: <120832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120832
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an existing PR/issue regarding adding some sort of linting system to the CI to help avoid nitpicky manual reviews?

IIRC this was brought up a few times on IRC, but I don't know of any existing issue. However:

* IMHO it doesn't matter anyways whether we do e.g. `callPackage ./. {}` vs `callPackage ./. { }`.
* The last time this was discussed in `#nixos-dev` (IIRC) it was agreed that if we establish a formatter, it should be primarily used on new packages. Apart from the fact that formatting makes backports usually harder (because you'll run into way more merge conflicts), my experience is that most formatters (to be fair, I have to take a way closer look at both `nixfmt` and `nixpkgs-fmt`, but from what I've seen we'll have the problem here as well) make it harder to `git blame` a file. Despite the IMHO problematic name I generally use this to understand why a line of code looks the way it does when I don't understand it entirely.
  So what I want to say is, if we start using a formatter, I personally think that we should be careful with applying it to existing code.

_Originally posted by @Ma27 in https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-827403677_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120832
