From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Fri, 29 Oct 2021 19:51:41 +0000
Message-ID: <143525.rc739496440@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc739281183@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc739281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r739496440
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -0,0 +1,59 @@
> [...]
> +  unsupported = throw "Unsupported system";
> +  version = "0.10.0";
> +in buildPythonPackage {
> +  inherit version;
> +
> +  pname = "torchaudio";
> +
> +  format = "wheel";

In addition to the build time, these 4 packages(torch,vision,audio,libtorch) are released by https://pytorch.org/ at the same time. I think it's better to use these together at runtime.
