From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Mon, 09 Aug 2021 11:37:49 +0000
Message-ID: <91084.c895152428@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-895152428
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purcell @grahamc 

Apologies for digging up a closed PR. I wasn't quite sure where to ask the question.

I'm looking to load some images built with dockerTools.buildLayeredImage into Bazel, but if the intermediate layers are compressed, the load is faster.
https://discourse.nixos.org/t/dockertools-buildlayeredimage-possible-to-compress-layers/14417/5

From what I can gather from the awful specs, is that I'm looking for OCI compatible images that are:
`application/vnd.oci.image.layer.v1.tar+gzip`

From what I can ascertain, the default for Docker is to export images with compressed layers. It seems to be the default, but it doesn't seem to be required or recommended from what I can see.

Is there a reason why the `dockerTools` uses uncompressed intermediate layers or was this only easier to implement or not seen as necessary / useful? If I was to find time to create a patch, would it be accepted and would you help point me in the right direction? Or should it rather be a different function to `streamLayeredImage` / `buildLayeredImage`? Or is my only option to try and perform surgery on the image outside dockerTools using my own function to hack it to work for my needs?
