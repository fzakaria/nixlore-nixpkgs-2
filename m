From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: add descriptive messages when marked broken
Date: Mon, 18 Sep 2023 20:29:15 +0000
Message-ID: <255904.rc1329244245@nixpkgs.nixlore.dev>
In-Reply-To: <255904.patch.a11c1555527f@nixpkgs.nixlore.dev>
References: <255904@nixpkgs.nixlore.dev> <255904.patch.a11c1555527f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255904#discussion_r1329244245
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -105,6 +105,14 @@ let
>        rocm-runtime rocm-opencl-runtime hipify
>      ];
>    };
> +
> +  brokenConditions = {

Might as well `filterAttrs (_: cond: cond)` to skip the passing tests from nix eval
