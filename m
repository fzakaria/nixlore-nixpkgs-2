From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: generate bootstrap tools for musl
Date: Sat, 07 Oct 2023 19:45:07 +0000
Message-ID: <258564.c1751803580@nixpkgs.nixlore.dev>
In-Reply-To: <258564@nixpkgs.nixlore.dev>
References: <258564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258564#issuecomment-1751803580
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now pushed a third attempt at this, that avoids the complexity the second attempt still hadn't figured out.

The problem in both previous attempts has been that converting everything to use config triples is a huge job, with various side effects like renaming almost every single Hydra job.

This new attempt recognises that the list of platforms with bootstrap tools built on Hydra was already distinct from the list of platforms everything else was built for, so it just makes that a bit clearer, and then changes just that list to config triples.  This way, we can achieve the goal of musl bootstrap tools built by Hydra, without doing a total overhaul of Hydra job generation in Nixpkgs.

More info in commit messages.
