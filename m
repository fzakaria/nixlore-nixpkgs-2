From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Thu, 21 Sep 2023 10:33:08 +0000
Message-ID: <253876.c1729300833@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1729300833
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am absolutely unhappy about the handling of this PR.

Changes to the test driver were done without waiting for the code owner (@tfc) on them.

This PR was insufficiently tested as cross-compilation was broken even though it was mentioned explicitly in https://github.com/NixOS/nixpkgs/pull/253876#discussion_r1327626076.

This PR was rushed and merged too fast given the open unresolved comments, I am inclined to revert to it, @nbraud.

Given the controversy around `sudo-rs` and its maintenance, I agree that `sudo-rs` should gain its own module in the time being as `sudo-rs` **is not** a 1:1 drop-in replacement of `sudo`, it contains edge cases and subtelties and I am not so sure you are promising here to deal with them moving forward.

Rather than dealing with more issues for the upcoming 23.11 release of NixOS, `sudo-rs` can only come via a new NixOS module or will have to wait after November, that's my personal take on the whole situation.
