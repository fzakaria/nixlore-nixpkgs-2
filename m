From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio-bin: init at 0.9.1
Date: Sat, 13 Nov 2021 22:47:36 +0000
Message-ID: <139798.rc748774169@nixpkgs.nixlore.dev>
In-Reply-To: <139798.rc748753242@nixpkgs.nixlore.dev>
References: <139798@nixpkgs.nixlore.dev> <139798.rc748753242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139798#discussion_r748774169
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "torchaudio";
> +
> +  format = "wheel";
> +
> +  src =
> +    let pyVerNoDot = lib.replaceStrings [ "." ] [ "" ] python.pythonVersion;
> +        unsupported = throw "Unsupported system";
> +        srcs = (import ./binary-hashes.nix version)."${stdenv.system}-${pyVerNoDot}" or unsupported;

Is it top-level system variable? If so, it has changed.
