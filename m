From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Fri, 22 Sep 2023 07:35:31 +0000
Message-ID: <255998.rc1333996755@nixpkgs.nixlore.dev>
In-Reply-To: <255998.rc1332281620@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.rc1332281620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1333996755
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -540,18 +573,19 @@ in buildPythonPackage {
>      hello = tf.constant("Hello, world!")
>      tf.print(hello)
>  
> +    # need to move keras-based test to keras package

Yes, I know, many features still work with `keras` 2.11.0 and `tensorflow` 2.13.0. But keeping the test means we need to depend on `keras`, which I consider to be wrong. The 2.13.1 `keras` update (https://github.com/NixOS/nixpkgs/pull/256470) was only possible by depending on `tensorflow` since `fetchPypi` could not grab it, and I had to resort to building from source. And more generally, as long as we block `keras` source builds by requiring it to be present before `tensorflow`, we will always be bound to use the upstream build artifacts in `keras`, instead of being able to independently build from source. Which is why I consider the dependency to be a bug (https://github.com/NixOS/nixpkgs/issues/255733).

No problem, though. I can come up with a small TF-only test script. Maybe some `autodiff` example using `GradientTape`.
