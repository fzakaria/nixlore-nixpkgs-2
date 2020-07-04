From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Sat, 04 Jul 2020 22:01:47 +0000
Message-ID: <91446.rc449808786@nixpkgs.nixlore.dev>
In-Reply-To: <91446.rc449003170@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev> <91446.rc449003170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#discussion_r449808786
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5212,7 +5210,7 @@ in {
>    protobuf = callPackage ../development/python-modules/protobuf {
>      disabled = isPyPy;
>      doCheck = !isPy3k;
> -    protobuf = pkgs.protobuf3_8;
> +    protobuf = pkgs.protobuf3_12;

TensorFlow [requires](https://github.com/tensorflow/tensorflow/blob/v2.2.0/tensorflow/tools/pip_package/setup.py#L63) `protobuf >= 3.8.0`, not `==`.

#81278 bumped this line from 3.7 to 3.8, but doesn’t seem to indicate that a later version wouldn’t have worked. tensorflow/tensorflow#35573 appears to be an issue with a specific binary distribution.

I see no reason to think it wouldn’t work if everything consistently used the current stable version. Why not `protobuf = pkgs.protobuf`?
