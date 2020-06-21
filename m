From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-ext4-fs: increase fudge factor from 1.03 to 1.10
Date: Sun, 21 Jun 2020 19:55:57 +0000
Message-ID: <91214.c647174200@nixpkgs.nixlore.dev>
In-Reply-To: <91214@nixpkgs.nixlore.dev>
References: <91214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91214#issuecomment-647174200
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the actual solution would be to make use of a tool that is made to create a filesystem with a tool that is better suited for the task of making a filesystem with predefined contents. [`make_ext4fs`](https://github.com/NixOS/nixpkgs/pull/67744) is such a tool. It is [recommended by the reproducible-builds project](https://reproducible-builds.org/docs/system-images/) to make filesystem images.

This, in turn, *does not need fudge factor*. It *knows* about ext4 in intricate levels enough that it builds the filesystem from the inside out, finishing with the structures, leaving enough free space so things *just work*.

(If you're a specific individual whom I shared a fudge factor thing with yesterday, using `make_ext4`, I reviewed the comments in the implementation and it's only relevant when computing available space from *a partition size*.)

* * *

So, for this PR, I :+1: it, it's okay for now to bump up the fudge factor, but anything more involved should prefer switching to a tool made for the task, which in addition brings us reproducible filesystem images for free.
