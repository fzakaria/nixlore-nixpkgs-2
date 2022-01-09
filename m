From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-datasets: init at 4.4.0
Date: Sun, 09 Jan 2022 22:07:56 +0000
Message-ID: <154117.rc780837780@nixpkgs.nixlore.dev>
In-Reply-To: <154117.rc780832793@nixpkgs.nixlore.dev>
References: <154117@nixpkgs.nixlore.dev> <154117.rc780832793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154117#discussion_r780837780
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    # Requires `tensorflow_docs` which is not packaged in `nixpkgs` and the test is for documentation anyway.
> +    "tensorflow_datasets/scripts/documentation/build_api_docs_test.py"
> +
> +    # Not a test, should not be executed.
> +    "tensorflow_datasets/testing/test_utils.py"
> +
> +    # Require `gcld3` and `nltk.punkt` which are not packaged in `nixpkgs`.

NLTK doesn't bundle the data into its package - it downloads the data "on demand", which doesn't work in sandbox. See also https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/nltk/default.nix#L25 I think ideally NLTK should be packaged in a modular way so that its datasets are provided as independent packages, but I don't know how difficult that's going to be and that's way beyond the scope of this PR anyway :-)
