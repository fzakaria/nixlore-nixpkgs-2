From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] python3Packages.sphinx: fails to build on staging
Date: Fri, 03 Dec 2021 21:07:07 +0000
Message-ID: <147547.c985828314@nixpkgs.nixlore.dev>
In-Reply-To: <147547@nixpkgs.nixlore.dev>
References: <147547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147547#issuecomment-985828314
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking into this but running into other Python issues, so I figured I'd give some explanation of the diff so someone else could look into this from the Linux side maybe.

The Sphinx source contains a test file named `tests/roots/test-images/testimäge.png`. The default file system for Darwin used to be HFS+, I think this changed with Big Sur might've been earlier. The x86_64-darwin Hydra builders still run HFS+. The reason the file system matters is that it is case insensitive, not relevant right now but causes similar issues, and it is normalizing, using normal form D. On Linux the custom is to use normal form C even though file systems don't tend to be normalizing. This means the `ä` in this file name is represented using NFC but when the tarball is unpacked and written to disk it is normalized to NFD. Then when Nix computes the hash to check the FOD it doesn't match. The only way I could think of to solve this was to change the file name so it is unaffected by normalization. The replacement character needs to be unicode because the original intent is for it to have characters outside of the ASCII range. The test using this file can be fixed for Darwin with some calls to Python's unicode `normalize()` function (but that's a terrible patch because it can hide real issues). However, the problem would remain that the FOD hash does not match when built from a system with a normalizing file system. So the alternative would be to make the FOD hash conditional on the platform (as the closest metric linked to the normalizing properties of the file system) but that would still double the amount of caching Hydra has to do for almost no reason.
