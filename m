From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 22 Apr 2022 23:32:28 +0000
Message-ID: <168745.c1107041357@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#issuecomment-1107041357
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something to keep in mind for future: if pytorch says RuntimeError: Unable to find a valid cuDNN algorithm to run convolution, what it really means is "you probably have hanging around a shell with tensorflow or jax and they've pre-allocated all available video memory"

I've had something similar happen with JAX: it says can't find cuDNN... when in reality it just can't initialize cuDNN bc something else is hogging all the GPU memory
