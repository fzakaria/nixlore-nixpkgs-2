From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Wed, 10 Nov 2021 01:22:04 +0000
Message-ID: <143525.rc746174230@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc744544575@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc744544575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r746174230
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  pname = "torchaudio";
> +
> +  format = "wheel";
> +
> +  src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
> +
> +  disabled = !(isPy37 || isPy38 || isPy39);

I was wrong.
Finally use `disabled =! (pythonAtLeast "3.7" && pythonOlder "3.10")`.
