From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Fri, 16 Jun 2023 09:01:57 +0000
Message-ID: <226734.rc1231986011@nixpkgs.nixlore.dev>
In-Reply-To: <226734.r1483044112@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.r1483044112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1231986011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -120,5 +120,7 @@ buildPythonPackage rec {
>      changelog = "https://github.com/open-mmlab/mmcv/releases/tag/v${version}";
>      license = with licenses; [ asl20 ];
>      maintainers = with maintainers; [ rxiao ];
> +    # There are issues with the test pytorch tests on Darwin.

But the otherwise the package works? Then we only disable the tests.

if it does not work at all we would rather mark it broken.

Also the comment is rather vague. What issues? Can we link something? It should give some details but not to much.
