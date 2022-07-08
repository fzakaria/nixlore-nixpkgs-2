From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: add Nixpkgs default arguments as input
Date: Fri, 08 Jul 2022 14:03:58 +0000
Message-ID: <160061.c1179027009@nixpkgs.nixlore.dev>
In-Reply-To: <160061@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061#issuecomment-1179027009
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It was not intended as a dependency injection system.

Then it should not invoke the `outputs` function, and certainly not for the outputs of any of the inputs.

> I don't think there is that much that can be simplified further [...] The only major thing to reconsider is the input override mechanism

If you don't invoke the `outputs`, the user can assemble their inputs' outputs in any way they like using the Nix language, making the input override and follows mechanisms redundant. Follows has been a source of bugs, and I'm still getting weird behavior when I update an input flakeref sometimes. Good riddance?

> since the flake spec is already pretty minimal.

Where do I find the latest spec?

> functions (at least as done in Nix) are not suitable for configuration [...] NixOS module system

Yet the module system fits within the functional paradigm, which illustrates the point that a small Nix is good and supports both ease of use (config modules) and fairly complicated transformations (functions in modules). The same can apply to a more minimal implementation of the flake goals; properly excluding dependency injection.
