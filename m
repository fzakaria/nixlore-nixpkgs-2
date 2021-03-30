From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Tue, 30 Mar 2021 17:16:36 +0000
Message-ID: <118018.c810435172@nixpkgs.nixlore.dev>
In-Reply-To: <118018@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#issuecomment-810435172
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth, thank you very much for the nice comment and the review.

> To reduce the amount of garbage in the Nix store, it would be better to implement this as a single derivation that processes a list of images. I know this derivation is prettier and can be used for the same goal, but the performance difference is rather significant because of the size.

I agree, I didn't want to do that upfront in case it lead to unnecessary complexity. Fortunately, it looks like that wasn't the case.

> Further improvement is possible if you back this function by a function `streamMergedImage`, similar to `streamLayeredImage`, but I don't think we need to require that. (Perhaps it would be considerate ;) )

Yes, this would indeed be nice (and considerate :P). I couldn't figure out what to do about the files that are created while
constructing the merged tarball though. Would a `mktemp -d` call be sufficient or is there some other more applicable way of handling these files when running outside of a derivation?

I tried to look at the Python code for the `streamLayeredImage` but as far as I can tell the only file written to was stdout. It's not impossible to do the merge of the `manifest.json` and `repositories.json` files in memory and stream the layer contents similar to what's done in the Python script but the complexity to achieve that is quite a bit greater than this bash script.

> What we do need is a test for this function. You can add it to `nixos/tests/docker-tools.nix`. If you need a new example image, you can add it to `pkgs/build-support/docker/examples.nix`.

I added a couple of basic tests that verify that the expected images are loaded.

> If I understand it correctly, you can also use this to produce a multi-arch image. You can test this by merging a cross-compiled version of the same image. This should also go in `nixos/tests/docker-tools.nix`, not `nixos/tests/docker-tools-cross.nix` because that file is for tests that need to _run_ the cross-compiled image as well.

I'm not sure if multi-arch images are possible. What the function does is that it adds multiple images into the same tarball. However, to have a multi-arch image you'd end up with one image per architecture and you'd have to make sure that the
tags for the images are different between architectures, otherwise you just get the last image in the list. What did you imagine the multi-arch image scenario looking like?
