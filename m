From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 27 Jan 2023 14:47:00 +0000
Message-ID: <212795.rc1089044627@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1088913528@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1088913528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1089044627
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/setuptools-rust-hook.sh b/pkgs/development/python-modules/setuptools-rust/setuptools-rust-hook.sh
> @@ -0,0 +1,27 @@
> [...]
> +    # building setuptools-rust. It is the same version as the one we use to
> +    # build setuptools-rust for but possibly for a different target platform.
> +    # The easiest way is to use Python as provided in the package that uses this
> +    # hook.
> +    local pypath
> +    pypath="$(command -v python)"
> +    pypath="${pypath%/bin/python}"
> +    export PYO3_CROSS_LIB_DIR="$pypath/lib/@pyLibPrefix@"

We should make the spliced python available in the passthru probably, like we did now for build only.
