From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Tue, 09 Nov 2021 20:45:49 +0000
Message-ID: <143525.rc746022699@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc744544575@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc744544575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r746022699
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

> In this case, it will be disabled = ! (pythonOlder "3.6" && pythonAtLeast "3.9").

That look already much better.

>  When we'd like to pass 3.7, 3.8 and 3.9, can we specify the version like 3.7 <= version && version < 4.0?

I don't know, probably but the overhead is probably not worth it.
