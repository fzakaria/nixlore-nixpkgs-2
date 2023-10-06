From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Fri, 06 Oct 2023 14:33:59 +0000
Message-ID: <255998.c1750785647@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1750785647
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I rebased against `master` on September 24th, GitHub says it's mergeable.
> 
> My bad, the enormous number of rebuild comes from the change you made to protobuf. Usually, the changes to protobuf are merged to `staging` as they trigger many rebuilds.

Yeah, I initially went against `staging` until @mweinelt suggested this should go into `master`. But since then, I touched `protobuf` because we need `python/google/protobuf/proto_api.h` from it.

I'll try to get access to `protobuf`'s `python` directory similarly to how `pythonModules.protobuf` does it, so we can leave `protobuf` alone.

Might be interesting to figure out whether there are more packages that need access to `protobuf`'s Python API without going through `pythonModules.protobuf`, which might be a reason to permanently export the headers from `protobuf`.
