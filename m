From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sat, 28 Oct 2023 23:57:31 +0000
Message-ID: <257780.r1702851184@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#pullrequestreview-1702851184
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-furry-hubofeverything, this is some great work, thank you!

Personally, I'd like to go through the changes in more detail. I see that github is very confused about moving `default.nix` to `derivation.nix`, both in the [branch diff](https://github.com/NixOS/nixpkgs/compare/master...the-furry-hubofeverything:nixpkgs:blender-improvements) and the [commit](https://github.com/NixOS/nixpkgs/pull/257780/commits/14c39986cde386bffaf48a993d6b0b9bf03fa10a) views. I tried to insert a [commit](https://github.com/SomeoneSerge/nixpkgs/commit/41ac9dd465f6ebc7b2d84b3f850112487735c1d3) that moves `default.nix` without creating the new file. This [fixed the diff in the commit view](https://github.com/SomeoneSerge/nixpkgs/commit/f69fec7557169c0daa3e81a0ef188cf99d27cd1c), but not [the diff for the branch](https://github.com/SomeoneSerge/nixpkgs/compare/master...SomeoneSerge:nixpkgs:blender-improvements?expand=1). I can't say if this is worth it but maybe if you try this trick I could attach comments to specific commits (they'll still look broken in the merged view). This also seems to fix `git blame` (at least for me locally). Maybe there are better ways though

RE: `blender-with-packages = throw ...`

👍🏻 I think it's for the best, let the people update manually

It's also maybe worth explicitly noting that with this change Hydra will be building quite a few more versions of `blender` (which imo is a good thing)
