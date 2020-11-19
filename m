From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken srcs
Date: Thu, 19 Nov 2020 21:23:15 +0000
Message-ID: <104048.c730645176@nixpkgs.nixlore.dev>
In-Reply-To: <104048@nixpkgs.nixlore.dev>
References: <104048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104048#issuecomment-730645176
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads-up @Atemu!
I found a fix for x32-edit and m32-edit and I'll do a PR for them asap.  (ie when I have a clean git state in my $NIXPKGS dir)

For hybridreverb2 I did not find the exact cause of problem though.
``nix-env`` complains: 
```
fatal: reference is not a tree: 78aec68237daa504c3ef87fc03e010695ace6684
Unable to checkout 78aec68237daa504c3ef87fc03e010695ace6684 from https://github.com/jpcima/JUCE.git.
```
When I look into the [.gitmodules](https://github.com/jpcima/HybridReverb2/blob/v2.1.1/.gitmodules), there is a pointer to https://github.com/jpcima/JUCE.git, but I don't understand why nix-env tries to download a non-existing reference.
I looked in various places for the 78ae... string, but didn't find it:  nixpkgs, hybridreverb2, JUCE.

Any pointers on why it tries to download this specific version of JUCE?

PS:

At first I thought it was an upstream problem, that had occured before, so I commented on a, what I thought to be relevant, [issue](https://github.com/jpcima/HybridReverb2/issues/6), but a regular git clone works just fine:
```
git clone https://github.com/jpcima/HybridReverb2.git --recursive
```
