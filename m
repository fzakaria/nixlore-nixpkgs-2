From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Thu, 16 Feb 2023 12:16:57 +0000
Message-ID: <187303.rc1108393722@nixpkgs.nixlore.dev>
In-Reply-To: <187303.rc1108095225@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.rc1108095225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1108393722
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  # no idea why it looks there - symlink .json lang (everything)
> +  postInstall = ''
> +    for x in $out/share/DisplayCAL/*; do
> +      ln -s $x $out/lib/python3.10/site-packages/DisplayCAL
> +    done
> +
> +    for binary in "$out/bin/"*; do

Is that an attribute in the set for `buildPythonApplication`?
