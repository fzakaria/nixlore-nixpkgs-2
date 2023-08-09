From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: pin wxPython
Date: Wed, 09 Aug 2023 11:44:45 +0000
Message-ID: <243787.rc1288358167@nixpkgs.nixlore.dev>
In-Reply-To: <243787.rc1283068262@nixpkgs.nixlore.dev>
References: <243787@nixpkgs.nixlore.dev> <243787.rc1283068262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243787#discussion_r1288358167
X-GitHub-Login: SuperSandro2000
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

> I don't follow... I _do_ want a different specific version of wxpython here, otherwise easyabc breaks.

some other dependency could also use it and we want to make sure that we only use one wxpython for everything
