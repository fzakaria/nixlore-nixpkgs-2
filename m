From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add tzdata as dependency and set tzdir env var
Date: Thu, 03 Nov 2022 09:44:11 +0000
Message-ID: <199163.c1301851743@nixpkgs.nixlore.dev>
In-Reply-To: <199163@nixpkgs.nixlore.dev>
References: <199163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199163#issuecomment-1301851743
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can see the effect of missing tzdata by e.g. evaluating: (current-time-zone nil "America/New_York") . It should give current offset and timezone in New York (EDT at time of writing). In Nix emacs without the patch I get (0 "America"), so zero offset and incorrect timezone abbreviation.

Could you add this explanation to the commit message?

On my NixOS machine though, `(current-time-zone nil "America/New_York")` evals to `(-14400 "EDT")`.

> Since the tzdata package is present in nixpkgs and in used in various derivations I assume there is a demand for the precise zoneinfo that it provides?

I'm asking why it's in buildInputs. You're already wrapping emacs with the env var. buildInputs is for things that Emacs' build process uses.
