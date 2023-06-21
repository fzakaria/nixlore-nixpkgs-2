From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: statically link against magma
Date: Wed, 21 Jun 2023 20:01:06 +0000
Message-ID: <238465.c1601591673@nixpkgs.nixlore.dev>
In-Reply-To: <238465@nixpkgs.nixlore.dev>
References: <238465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238465#issuecomment-1601591673
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> static -> cudaSupport iiuc? in that case can we add an assert
> 
> ```
> assert static -> cudaSupport;
> ```
> 
> or add it to `meta.broken`?

Kind of?

You can pass `static = true` to Magma independently of the values of `cudaSupport` or `rocmSupport` and get a static library. (I wasn't able to get Magma building with `rocmSupport` and `static`, though that may just be me.)

The Nixpkgs-wide default version of Magma exposed is still the dynamically linked version.

However, when building PyTorch with `cudaSupport`, you're opted-in to building a static copy of Magma. That's why I introduced the `magma-cuda-static` package, distinct from `magma-cuda`.

For that reason, in my mind I see it as `cudaSupport -> static`. But `static -> cudaSupport` also makes sense with the context that I wasn't able to get Magma to compile with `static` and `rocmSupport`.

Is it worth adding an assert to make sure that Magma is only ever built statically when `cudaSupport` is enabled?

If you can reproduce the build failures I was getting when building Magma with `static` and `rocmSupport`, I'd feel more comfortable adding `static && rocmSupport` to `meta.broken`.
