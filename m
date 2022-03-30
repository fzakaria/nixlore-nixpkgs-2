From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [proposal] split up `cudatoolkit` package into its constituent pieces
Date: Wed, 30 Mar 2022 18:09:03 +0000
Message-ID: <163704.c1083454974@nixpkgs.nixlore.dev>
In-Reply-To: <163704@nixpkgs.nixlore.dev>
References: <163704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163704#issuecomment-1083454974
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can try to generate a combined package but I think we can just keep the class behemoth for the packages not yet migrated.

Yeah, that's fine as well. Just so long as we have a way to migrate people over.

> What is the issue with the current cudnn packages we fetch? Are those too big as well?

It is rather large and unwieldy. I just realized though that it's already packaged in a somewhat sensible way (expanding and patching a tgz file). See eg https://cs.github.com/NixOS/nixpkgs/blob/a8f938c15c84df4bef8e920fac71cd876188fa9e/pkgs/development/libraries/science/math/cudnn/generic.nix.

It would be really nice if we could make cudnn, cutensor, etc be sub-packages of `cudatoolkitPackages`. That way you'd always get a consistent package combo without having to go through the fuss of using things like "cudnn_8_1_cudatoolkit_10_2".
