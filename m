From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Mon, 13 Jun 2022 09:34:02 +0000
Message-ID: <173452.c1153694941@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#issuecomment-1153694941
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PlumpMath Thanks for your effort to add nbb to nixpkgs.

Since nbb is distributed as an npm package, I'd go with a pragmatic approach and just add the npm package to the list node packages in nix. If you are not familiar with it, here are the docs: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#adding-and-updating-javascript-packages-in-nixpkgs

I tried that, and I was able to run the nbb repl.

The main issue I see with building it from source is that Clojure is not well supported in nixpkgs. There are some efforts to improve the situation, like [clj2nix](https://github.com/hlolli/clj2nix), [clojure-nix-locker](https://github.com/bevuta/clojure-nix-locker) or [clj-nix](https://github.com/jlesquembre/clj-nix) (I'm the author of the last one), but none of those are on nixpkgs yet. I'd go with the node package for now, and if in the future one of those gets into nixpkgs, we could consider trying to build nbb from the source.
