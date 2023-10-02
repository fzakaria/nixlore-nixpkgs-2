From: "mihaimaruseac" <mihaimaruseac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tensorflow-bin: 2.13.0 -> 2.15.0
Date: Mon, 02 Oct 2023 16:12:06 +0000
Message-ID: <258546.c1743309427@nixpkgs.nixlore.dev>
In-Reply-To: <258546@nixpkgs.nixlore.dev>
References: <258546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258546#issuecomment-1743309427
X-GitHub-Login: mihaimaruseac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I don't exactly see the link between the `AttributeError` and the rest of the traceback, I guess that this is related to a recent deprecation in `ml-dtypes`.
> Tensorflow [has pinned `ml-dtypes` to 2.0.0](https://github.com/tensorflow/tensorflow/pull/61943).
> This has also been reported in [jax](https://github.com/google/jax/issues/17693) and [tensorflow-onnx](https://github.com/onnx/tensorflow-onnx/issues/2245).

TF adjacent developer here. The issue here is that `ml_dtypes` released a backwards incompatible version as TF started the builds for the final release (the release itself took too long, for reasons that are offtopic for this). The main branch of the repository already has a fix but the release team decided to not waste time looking for the fix and instead just add the upper bound on `ml-dtypes` for this release only.
