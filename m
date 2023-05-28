From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] master_me: init at 1.2.0
Date: Sun, 28 May 2023 18:09:21 +0000
Message-ID: <226373.rc1208615992@nixpkgs.nixlore.dev>
In-Reply-To: <226373.patch.060a39096f18@nixpkgs.nixlore.dev>
References: <226373@nixpkgs.nixlore.dev> <226373.patch.060a39096f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226373#discussion_r1208615992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/master_me/default.nix b/pkgs/applications/audio/master_me/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  buildInputs = [ libGL libX11 libXext libXrandr ]
> +                ++ lib.optionals stdenv.isDarwin [ Cocoa ];
> +
> +  postPatch = ''
> +    patchShebangs ./dpf/utils/
> +    substituteInPlace ./dpf/utils/res2c.py \
> +      --replace '/usr/bin/env python3' ${python3.interpreter}

patchShebangs is not working if it can't find python in any of the inputs
