From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Sun, 24 Sep 2023 21:35:49 +0000
Message-ID: <255998.rc1335248833@nixpkgs.nixlore.dev>
In-Reply-To: <255998.rc1332281620@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.rc1332281620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1335248833
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -540,18 +573,19 @@ in buildPythonPackage {
>      hello = tf.constant("Hello, world!")
>      tf.print(hello)
>  
> +    # need to move keras-based test to keras package

Yeah, here's an example we could use:
```py
x = tf.Variable(3.0)
with tf.GradientTape() as tape:
    y = x * x
dy_dx = tape.gradient(y, x).numpy()
assert dy_dx == 6.0
```
I'm not too picky on the specifics, but it'd be nice to replace the existing test as opposed to dropping it
