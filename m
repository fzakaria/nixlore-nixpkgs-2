From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: init at unstable-2023-01-07
Date: Thu, 02 Feb 2023 15:21:14 +0000
Message-ID: <214174.rc1094674527@nixpkgs.nixlore.dev>
In-Reply-To: <214174.rc1094664066@nixpkgs.nixlore.dev>
References: <214174@nixpkgs.nixlore.dev> <214174.rc1094664066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214174#discussion_r1094674527
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/material-symbols/default.nix b/pkgs/data/fonts/material-symbols/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ util-linux ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    rename '[FILL,GRAD,opsz,wght]' "" variablefont/*

I changed it to `pkgs.rename`, hopefully that works for darwin as well.
