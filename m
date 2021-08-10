From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Tue, 10 Aug 2021 00:25:51 +0000
Message-ID: <91084.c895639161@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-895639161
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @groodt,

> From what I can gather from the awful specs, is that I'm looking for OCI compatible images that are: `application/vnd.oci.image.layer.v1.tar+gzip`

`streamLayeredImage` is aiming to implement is [Docker Image Specification v1.2 ](https://github.com/moby/moby/blob/master/image/spec/v1.2.md), and as far as I can see it does not mention being able to compress the layers.

I am not super familiar with OCI compatible images, so I don't know if they are compatible/similar to what is implemented; or even possible to implement this with our unusual appraoch.

> Is there a reason why the dockerTools uses uncompressed intermediate layers or was this only easier to implement or not seen as necessary / useful

The reason I can think of is that, `streamLayeredImage` works by traversing the store paths twice, initially just to calculate the file sizes of the layers, and again to actually stream it as a tarball. This was the only way to stream the tarball without writing to disk; since `tar` file format puts the file size before the file contents, and that forces us to calculate the layer size before emitting the layer itself. If we were to compress the layers, I assume that'd require us to do the compression twice, and I'm afraid that'd be too wasteful.

> If I was to find time to create a patch, would it be accepted and would you help point me in the right direction?

If it ends up as a performance gain (smaller images, faster image creation etc.), I don't see why it wouldn't be accepted. As for the direction, it's pretty much modifying `stream_layered_image.py` to emit a tarball according to the standard. I can't say more because I just don't know the OCI standard, but I'd be happy to help if you have any questions with the existing script/approach.

> Or is my only option to try and perform surgery on the image outside dockerTools using my own function to hack it to work for my needs?

To be honest, that sounds like the easiest. Likely something like `skopeo` can do the trick. If you're keen to contribute and think that is useful, maybe we should even have it as part of `dockerTools` in some form.
