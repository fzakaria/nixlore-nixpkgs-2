From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-datasets: init at 4.4.0
Date: Sun, 09 Jan 2022 12:22:36 +0000
Message-ID: <154117.rc780774697@nixpkgs.nixlore.dev>
In-Reply-To: <154117.rc780760250@nixpkgs.nixlore.dev>
References: <154117@nixpkgs.nixlore.dev> <154117.rc780760250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154117#discussion_r780774697
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    # Not a test, should not be executed.
> +    "tensorflow_datasets/testing/test_utils.py"
> +
> +    # Require `gcld3` and `nltk.punkt` which are not packaged in `nixpkgs`.
> +    "tensorflow_datasets/text/c4_test.py"
> +    "tensorflow_datasets/text/c4_utils_test.py"
> +
> +    # Requires `bs4` which is not packaged in `nixpkgs`.

Oh, missed that one - thanks! The test now passes => removed it from the exclusions.
