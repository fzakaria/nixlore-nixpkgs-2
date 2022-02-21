From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package/module request: frigate
Date: Mon, 21 Feb 2022 21:49:31 +0000
Message-ID: <136706.c1047250712@nixpkgs.nixlore.dev>
In-Reply-To: <136706@nixpkgs.nixlore.dev>
References: <136706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136706#issuecomment-1047250712
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a quick look at the [dockerfiles](https://github.com/blakeblackshear/frigate/tree/master/docker). Here's what seems to be needed:

- It wants [nginx](https://github.com/blakeblackshear/frigate/blob/08f573aaa5ec0b9bf3d4b40388942254448b902a/docker/Dockerfile.nginx#L36-L44) somewhere (separate docker file), with support for file-aio, http_sub_module, http_ssl_module, threads, and custom modules nginx-vod-module nginx-secure-token-module nginx-rtmp-module
- It wants [ffmpeg with a bunch of codecs including nonfree](https://github.com/blakeblackshear/frigate/blob/08f573aaa5ec0b9bf3d4b40388942254448b902a/docker/Dockerfile.ffmpeg.amd64#L398-L432)
- It wants [a bunch of python modules](https://github.com/blakeblackshear/frigate/blob/08f573aaa5ec0b9bf3d4b40388942254448b902a/docker/Dockerfile.wheels#L25-L37)
- It wants [coral-edgetpu support](https://github.com/blakeblackshear/frigate/blob/08f573aaa5ec0b9bf3d4b40388942254448b902a/docker/Dockerfile.base#L27)
- It wants [vaapi support](https://github.com/blakeblackshear/frigate/blob/08f573aaa5ec0b9bf3d4b40388942254448b902a/docker/Dockerfile.amd64#L18)
- The [web frontend](https://github.com/blakeblackshear/frigate/tree/master/web) sems to be a nodejs app but there's also a separate [daemon in python](https://github.com/blakeblackshear/frigate/tree/master/frigate)

All in all, it seems non-trivial to package and support, but no doubt once packaged it would be superior to their current set of Docker overlays, possibly they'd switch.

I suppose the easier option is to just run the docker image... Not sure how easy that is in NixOS.
