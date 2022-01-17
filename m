From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 03:06:06 +0000
Message-ID: <155290.rc785609221@nixpkgs.nixlore.dev>
In-Reply-To: <155290.patch.639ff4f23c31@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.patch.639ff4f23c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r785609221
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +  # Fixes error
> +  # Couldn’t recognize the image file format for file "*.svg"
> +  # at startup, see https://github.com/NixOS/nixpkgs/issues/56943
> +  strictDeps = false;
> +
> +  patches = [ ];
> +  # if debugging
> +  # substituteInPlace inputremapper/logger.py --replace "logger.setLevel(logging.INFO)"  "logger.setLevel(logging.DEBUG)"

Might make sense to add a separate debug argument, and only evaluate the code when the argument is set to true
