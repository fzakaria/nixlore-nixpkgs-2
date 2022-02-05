From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib-bin: 0.1.71 -> 0.1.75
Date: Sat, 05 Feb 2022 18:29:09 +0000
Message-ID: <158186.c1030675604@nixpkgs.nixlore.dev>
In-Reply-To: <158186@nixpkgs.nixlore.dev>
References: <158186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158186#issuecomment-1030675604
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: failing example with TFDS - for me even the baseline one (= without TFDS) fails, but at least in my case this seems to be the memory issue (I have just 2060 RTX => not a lot of memory available).

If I run the original (no TFDS) example prefixed with `XLA_PYTHON_CLIENT_MEM_FRACTION=.7 <cmd>` then it succeeds.

TFDS example on my machine needs two variables set: `TF_FORCE_GPU_ALLOW_GROWTH=true XLA_PYTHON_CLIENT_MEM_FRACTION=.7` and then it succeeds as well, setting only one of these is not sufficient.

In your case I suspect setting just `TF_FORCE_GPU_ALLOW_GROWTH=true` should be sufficient (= to prevent TF allocating all GPU memory leaving nothing to JAX) - I suspect this is the key issue why it breaks for you with TFDS.
