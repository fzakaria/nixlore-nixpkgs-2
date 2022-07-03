From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: useRandomLayers option in dockerTools.buildLayeredImage
Date: Sun, 03 Jul 2022 19:07:39 +0000
Message-ID: <180017.c1173154988@nixpkgs.nixlore.dev>
In-Reply-To: <180017@nixpkgs.nixlore.dev>
References: <180017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180017#issuecomment-1173154988
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Adding entropy makes the image builds unreproducible, so I don't think this is the way to go.~ I glossed over `/dev/zero` which makes `jq` behavior _pseudo_-random. Nonetheless, it is less predictable and loses reuse over successive versions of an image.

A number of solutions has been proposed for the layering algorithm, each with their own merits, but most of them written `jq`, which is not sustainable. We should first make the algorithm pluggable and provide a better framework for its implementation
`jq` is not sustainable because it (or its idiomatic use) lacks features such as _variable names_ that help the reader, or comments. Implementing any graph algorithms is not feasible, and I don't think we should invent a test framework for it.

https://github.com/NixOS/nixpkgs/pull/122608 successfully migrated the layering algorithm from jq to python, among other changes, but stalled because the contributor ran out of time and the code was too experimental. It seems that its python framework can be salvaged.
