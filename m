From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 30 Sep 2021 14:35:13 +0000
Message-ID: <137069.c931380836@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#issuecomment-931380836
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is definitely not the way to go. Please check whether we can relax tensorflow's version constraints rather than introducing two new versioned attributes in `python-packages.nix`.
> 
> For better or worse, tensorflow is quite good about dependency version hygiene. For example, the gast version is capped for a reason (https://github.com/tensorflow/tensorflow/blob/v2.6.0/tensorflow/tools/pip_package/setup.py#L97-L99). And generally speaking, major clang versions have significant incompatibilities.

"newer versions are incompatible with the rest of the ecosystem" is a very unspecific reason. I'm just asking you to try to unpin these dependencies and see if anything breaks. If unpinning clang does break things, we should only package the version of clang that tensorflow needs. If unpinning gast breaks things, then we should think about downgrading that version. However, it seems like we successfully unpinned gast in the past.
