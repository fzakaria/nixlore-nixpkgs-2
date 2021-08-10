From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Tue, 10 Aug 2021 06:18:38 +0000
Message-ID: <91084.c895759919@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-895759919
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've written our own image building tools that generate OCI here https://github.com/iknow/nix-utils/tree/master/oci if you're interested (we also don't compress them though). The paradigm works a bit differently from `dockerTools` though, we eschew `runAsRoot` entirely and everything has to be specified declaratively. And since it's working with raw layers directly, there's a few footguns.

That said, based on my experience, it probably wouldn't be too hard to port `dockerTools` to build OCI instead and there are some advantages. Layer-wise, OCI is pretty much just an unpacked docker image so there's no need to do multiple passes as you don't have to put the layer tars into the main docker image tar. That should amount to less building done overall (and less space usage since you can share layers across images).
