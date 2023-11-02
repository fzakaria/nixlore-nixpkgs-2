From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsilence: init at 1.0.9
Date: Thu, 02 Nov 2023 23:43:56 +0000
Message-ID: <258179.rc1380895669@nixpkgs.nixlore.dev>
In-Reply-To: <258179.patch.6a8927c72a9f@nixpkgs.nixlore.dev>
References: <258179@nixpkgs.nixlore.dev> <258179.patch.6a8927c72a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258179#discussion_r1380895669
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unsilence/package.nix b/pkgs/by-name/un/unsilence/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    python3Packages.rich
> +    python3Packages.setuptools # imports pkg_resources.parse_version
> +  ];
> +
> +  makeWrapperArgs = [
> +    "--suffix PATH : ${lib.makeBinPath [ ffmpeg ]}"

moved ffmpeg from propagatedBuildInputs to the wrapper because the binaries are used
