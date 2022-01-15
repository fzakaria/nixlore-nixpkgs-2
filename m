From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 1.10.0 (resurrected)
Date: Sat, 15 Jan 2022 11:03:54 +0000
Message-ID: <155058.rc785297263@nixpkgs.nixlore.dev>
In-Reply-To: <155058.rc785242909@nixpkgs.nixlore.dev>
References: <155058@nixpkgs.nixlore.dev> <155058.rc785242909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155058#discussion_r785297263
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # TODO: Use Nix provide only the source submodules that are needed.
> +    fetchSubmodules = true;
> +    # Remove unicode file names which leads to different checksums on HFS+
> +    # vs. other filesystems because of unicode normalisation.
> +    postFetch = ''
> +      rm -rf $out/winml/test/collateral/models/UnicodePath/
> +    '';
> +  };

Turns out there were only 3 required repositories. I've written some Nix to fetch them.
