From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: pin wxPython
Date: Fri, 04 Aug 2023 13:43:13 +0000
Message-ID: <243787.rc1284443232@nixpkgs.nixlore.dev>
In-Reply-To: <243787.rc1283068262@nixpkgs.nixlore.dev>
References: <243787@nixpkgs.nixlore.dev> <243787.rc1283068262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243787#discussion_r1284443232
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
> @@ -16,8 +16,18 @@ python39.pkgs.buildPythonApplication {
> [...]
> +    (wxPython_4_2.overrideAttrs (args: rec {
> +      version = "4.2.0";
> +      src = fetchPypi {
> +        inherit version;
> +        pname = "wxPython";
> +        hash = "sha256-ZjzrxFCdfl0RNRiGX+J093+VQ0xdV7w4btWNZc7thsc=";
> +      };
> +    }))

Sorry no idea what a "python package set overwrite" is 😕 

> we might end up with two different wxpython which will break the build.

I don't follow... I _do_ want a different specific version of wxpython here, otherwise easyabc breaks.
