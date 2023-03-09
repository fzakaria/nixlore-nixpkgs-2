From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn,python3Packages.tiny-cuda-nn: init 1.6
Date: Thu, 09 Mar 2023 22:44:48 +0000
Message-ID: <218166.rc1131704789@nixpkgs.nixlore.dev>
In-Reply-To: <218166.patch.aacbb6d021d6@nixpkgs.nixlore.dev>
References: <218166@nixpkgs.nixlore.dev> <218166.patch.aacbb6d021d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218166#discussion_r1131704789
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
> @@ -0,0 +1,155 @@
> [...]
> +, pythonSupport ? false
> +, stdenv
> +, symlinkJoin
> +, which
> +}:
> +assert lib.asserts.assertMsg
> +  (pythonPackages.torch.cudaSupport)
> +  "tiny-cuda-nn requires torch to be built with cudaSupport"; let

i'm still confused why these are on the same line. wouldn't it be cleaner to have the `let` on a separate line?
