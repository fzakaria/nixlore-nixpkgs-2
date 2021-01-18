From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mfcj835dwlpr: init at 3.0.1-1, mfcj835dw-cupswrapper: init at 3.0.0-1
Date: Mon, 18 Jan 2021 12:11:03 +0000
Message-ID: <94461.rc559523118@nixpkgs.nixlore.dev>
In-Reply-To: <94461.patch.bf7882ea25b5@nixpkgs.nixlore.dev>
References: <94461@nixpkgs.nixlore.dev> <94461.patch.bf7882ea25b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94461#discussion_r559523118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ mfcj835dwlpr ];
> +
> +  buildPhase = ''
> +    cd brcupsconfig
> +    make all

Please do not overwrite buildPhase but use preBuild, postBuild and Makeflags.
