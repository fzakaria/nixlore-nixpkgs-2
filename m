From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veusz: init at 3.3.1
Date: Wed, 16 Jun 2021 11:42:49 +0000
Message-ID: <93897.rc652607823@nixpkgs.nixlore.dev>
In-Reply-To: <93897.rc652118886@nixpkgs.nixlore.dev>
References: <93897@nixpkgs.nixlore.dev> <93897.rc652118886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93897#discussion_r652607823
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/veusz/default.nix b/pkgs/applications/graphics/veusz/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  preFixup = ''
> +    wrapQtApp "$out/bin/veusz"
> +  '';
> +
> +  # For some reason, if sip5 is found on the PATH, the option --sip-dir is
> +  # ignored in setupPyBuildFlags, see
> +  # https://github.com/veusz/veusz/blob/53b99dffa999f2bc41fdc5335d7797ae857c761f/pyqtdistutils.py#L292
> +  patchPhase = ''

I've added this change now. I guess it is better because one can still define patch files?
