From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Tue, 24 Oct 2023 13:55:25 +0000
Message-ID: <255998.rc1370204231@nixpkgs.nixlore.dev>
In-Reply-To: <255998.rc1369323915@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.rc1369323915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1370204231
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -529,29 +567,26 @@ in buildPythonPackage {
>    # TEST_PACKAGES in tensorflow/tools/pip_package/setup.py
>    nativeCheckInputs = [
>      dill
> -    keras
>      portpicker
>      tblib
>    ];
> +  # TODO write simple test without keras, or reactivate upstream tests

I had left it there as a reminder to move the old test into `keras`. But the `keras` package moved to KERAS 3 in the meantime, which is fully multi-backend. So this is probably unneeded by now.
