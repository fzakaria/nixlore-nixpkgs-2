From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Sun, 23 May 2021 16:53:10 +0000
Message-ID: <122687.rc637573581@nixpkgs.nixlore.dev>
In-Reply-To: <122687.rc637486898@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev> <122687.rc637486898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r637573581
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
> @@ -66,10 +66,23 @@ buildPythonPackage rec {
> [...]
> +    # NuSVC memmap tests causes segmentation faults in certain environments
> +    # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
> +    # (https://github.com/joblib/joblib/issues/563). See also:
> +    # https://github.com/scikit-learn/scikit-learn/issues/17582
> +    "-k 'not (NuSVC and memmap)'"
> +  ] ++ lib.optionals (!stdenv.isDarwin) [
> +    "-n" "$NIX_BUILD_CORES"
> +  ];

I'm quite sure that the crash mentioned in the post you're referring to was due to the syntax error in `disabledTests` which is now resolved. The same crash was happening on linux by that time BTW. This was not a darwin specific issue.
