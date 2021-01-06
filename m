From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage layers are 2x too big
Date: Wed, 06 Jan 2021 11:29:42 +0000
Message-ID: <94636.c755246646@nixpkgs.nixlore.dev>
In-Reply-To: <94636@nixpkgs.nixlore.dev>
References: <94636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94636#issuecomment-755246646
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@utdemir Unifying would be great. Right now we have both duplicate maintenance and features that are missing in the one or the other. The two are quite different though, but I'm sure something can be done.

Just unifying doesn't address the confusion around image `contents` though, which behaves differently in either implementation. Users will usually want to add symlinks to the root, but in some cases they do need to copy files to the root.
From a technical perspective they should have multiple options, which are currently hidden behind vague parameters.

 - copy files to the root
 - copy files to the root in a new layer
 - add to the `paths` of the single `buildEnv` / `symlinkJoin`
 - add extra store paths (should be rare because we always include full closures and you don't generally use an image in ways that require store paths that weren't already in the image for another reason)

The `contents` parameter is hugely misleading and should be renamed to something like `copyToRoot`.
The symlinking can be done in many ways, so I don't think it's the responsibililty of `buildImage` necessarily. We should just recommend `copyToRoot = pkgs.symlinkJoin { }`. Otherwise we'll have to create an unbounded number of such facades, for every variation, which inhibits understanding. See Fairbairn threshold and teaching a man how to fish.

> that has totally useless layering whenever there are more than ~100 layers

See https://github.com/NixOS/nixpkgs/issues/48462
