From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyscard: Fix build on Darwin
Date: Tue, 07 Jul 2020 00:31:12 +0000
Message-ID: <91717.rc450547466@nixpkgs.nixlore.dev>
In-Reply-To: <91717.rc450451266@nixpkgs.nixlore.dev>
References: <91717@nixpkgs.nixlore.dev> <91717.rc450451266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91717#discussion_r450547466
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscard/default.nix b/pkgs/development/python-modules/pyscard/default.nix
> @@ -30,6 +30,16 @@ buildPythonPackage rec {
> [...]
> +  # Since Nix reports a constant host version, but proxies to the
> +  # underlying library, it's not possible to determine the correct
> +  # expected error message.  This patch allows both errors to be
> +  # accepted.
> +  # See: https://github.com/LudovicRousseau/pyscard/issues/77
> +  # Building with python from nix on macOS version 10.13 or
> +  # greater still causes this issue to occur.
> +  patches = optionals withApplePCSC [ ./ignore-macos-bug.patch ];

Thanks! I made this change, removed the patch file, and squished it all into the original commit.
