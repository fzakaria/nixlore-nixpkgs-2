From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: init at unstable-2022-01-29
Date: Sat, 22 May 2021 02:51:23 +0000
Message-ID: <123954.rc637343579@nixpkgs.nixlore.dev>
In-Reply-To: <123954.patch.3ddec205563c@nixpkgs.nixlore.dev>
References: <123954@nixpkgs.nixlore.dev> <123954.patch.3ddec205563c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123954#discussion_r637343579
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    name = "vstsdk366_27_06_2016_build_61";
> +    src = requireFile {
> +      name = "${name}.zip";
> +      url = "https://www.steinberg.net/sdk_downloads/vstsdk366_27_06_2016_build_61.zip";
> +      sha256 = "05gsr13bpi2hhp34rvhllsvmn44rqvmjdpg9fsgfzgylfkz0kiki";
> +    };
> +    nativeBuildInputs = [ unzip ];
> +    installPhase = "cp -r . $out";

When I add ``license = lib.licenses.unfree;`` here, as [suggested](https://github.com/NixOS/nixpkgs/pull/89084#discussion_r431676581) by @OPNA2608  I get:
```
error: cannot coerce a set to a string, at /home/bart/source/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:201:11
```
