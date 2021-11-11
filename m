From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: Auto-update: 82 new, 111 updated, 4 removed
Date: Thu, 11 Nov 2021 22:39:54 +0000
Message-ID: <135066.c966675896@nixpkgs.nixlore.dev>
In-Reply-To: <135066@nixpkgs.nixlore.dev>
References: <135066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135066#issuecomment-966675896
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure I have the required knowledge to backport this.

It's juts git stuff. Checkout the release branch, cherry-pick the changes you want and then make a pull request targeting that branch. (Somebody correct me if I'm wrong)

> What would be your suggestions to get one or two extensions to work?

Simply use the `gnomeExtensions` attribute from a newer attribute set. No need to upgrade the whole system. Note that you may have to switch to `gnome40Extensions` (explicitly stating the version) once unstable has updated to 41. You can also put this into an overlay: `self: super: { gnomeExtensions = pkgsUnstable.gnomeExtensions; }`.

> I didn't find an other way to access buildShellExtension

Interesting, it was forgotten in `all-packages.nix`. Thanks for making me aware, I'll take care of this.
