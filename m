From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 10:58:54 +0000
Message-ID: <162063.c1054134748@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1054134748
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of structured configuration through a `settings` option and I think you have done a good job of that here. I think we need an escape hatch, though. Clearly the way you have written an escape hatch is causing you some trouble - you have tried very hard to be accommodating and I applaud you for that. In my opinion, though, we should go hard or go home: add a `configFile` option so the user can opt out of everything and provide their own text file for config. The format is simple yet quirky enough that I think this is a good idea. As an added bonus you don't have to feel guilty about keeping backwards compatibility for a release.

Take a look at the [mysql](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/databases/mysql.nix) module and how it declare the `configFile` option as an example if you want an example.

What do you think?
