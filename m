From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 14 Jun 2022 18:41:50 +0000
Message-ID: <177530.rc897207527@nixpkgs.nixlore.dev>
In-Reply-To: <177530.patch.e7ae1de1569c@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.patch.e7ae1de1569c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r897207527
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt-builder/0005-nix-use-NIX_BUILD_CORES-to-build-faster-by-default.patch b/pkgs/development/python-modules/pyqt-builder/0005-nix-use-NIX_BUILD_CORES-to-build-faster-by-default.patch
> @@ -0,0 +1,28 @@
> [...]
> +         options = super().get_options()
> +
> +         # Add our new options.
> ++
> ++        default_jobs = os.environ.get("NIX_BUILD_CORES", 1)
> +         options.append(
> +                 Option('jobs', option_type=int,
> ++                        default=default_jobs,

should we make this conditional on whether `enableParallelBuilding` is set?
