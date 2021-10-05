From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: add enableAllTerminfo option
Date: Tue, 05 Oct 2021 15:13:54 +0000
Message-ID: <140607.c934501216@nixpkgs.nixlore.dev>
In-Reply-To: <140607@nixpkgs.nixlore.dev>
References: <140607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140607#issuecomment-934501216
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an explicit list feels like it'd be forgotten too easily when new terminal emulators are added, but we can't just use `filter (drv: (builtins.tryEval (drv ? terminfo)).value) (attrValues pkgs)` to generate the list of terminfo packages either because it takes an inordinate amount of time for its usefulness and contains false positives (currently in haskellPackages ...

maybe if we added a nixos test that checks the actual list against a list generated from the current pkgs and some excludes, but at that point it's probably more work than it's worth. :(
