From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel_6: init with a WIP implem
Date: Wed, 31 Aug 2022 14:48:54 +0000
Message-ID: <186106.rc959683506@nixpkgs.nixlore.dev>
In-Reply-To: <186106.patch.b4f4f493318f@nixpkgs.nixlore.dev>
References: <186106@nixpkgs.nixlore.dev> <186106.patch.b4f4f493318f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186106#discussion_r959683506
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
> @@ -0,0 +1,673 @@
> [...]
> +
> +    genericPatches = ''
> +      # Substitute j2objc and objc wrapper's python shebang to plain python path.
> +      # These scripts explicitly depend on Python 2.7, hence we use python27.
> +      # See also `postFixup` where python27 is added to $out/nix-support
> +      #substituteInPlace tools/j2objc/j2objc_header_map.py --replace "$!/usr/bin/python2.7" "#!${python27}/bin/python"
> +      #substituteInPlace tools/j2objc/j2objc_wrapper.py --replace "$!/usr/bin/python2.7" "#!${python27}/bin/python"
> +      #substituteInPlace tools/objc/j2objc_dead_code_pruner.py --replace "$!/usr/bin/python2.7" "#!${python27}/bin/python"

Are these no longer needed?
