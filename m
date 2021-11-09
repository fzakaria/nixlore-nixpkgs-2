From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Tue, 09 Nov 2021 20:00:23 +0000
Message-ID: <143525.rc745968688@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc739281183@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc739281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r745968688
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

The main reason to use binary is that it is not in hydra.
There's nothing we can't build from source, but it can take up to 6 hours to build, and we'll need more time to try with cpu and cuda.
There is a huge loss of time when adding new features and changing build option every 3 months.
