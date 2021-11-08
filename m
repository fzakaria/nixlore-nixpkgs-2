From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Mon, 08 Nov 2021 09:33:54 +0000
Message-ID: <143525.rc744545536@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc739281183@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc739281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r744545536
X-GitHub-Login: SuperSandro2000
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

> It is to avoid the long build time of PyTorch CUDA builds.

because they are unfree and not on hydra?

> In addition to the build time, these 4 packages(torch,vision,audio,libtorch) are released by pytorch.org at the same time. I think it's better to use these together at runtime.

If they are releases as binaries the sources are also release, right?
