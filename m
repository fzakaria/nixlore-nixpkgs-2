From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Mon, 08 Nov 2021 09:32:41 +0000
Message-ID: <143525.rc744544575@nixpkgs.nixlore.dev>
In-Reply-To: <143525.patch.4d8d026e15e2@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.patch.4d8d026e15e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r744544575
X-GitHub-Login: SuperSandro2000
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

Please use pythonOlder and pythonAtLeast.
