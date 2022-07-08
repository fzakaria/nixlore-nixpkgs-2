From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Fri, 08 Jul 2022 14:19:31 +0000
Message-ID: <179817.rc916864649@nixpkgs.nixlore.dev>
In-Reply-To: <179817.rc916753827@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev> <179817.rc916753827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#discussion_r916864649
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    )
> +  '';
> +
> +  postPatch = ''
> +    chmod +x build-aux/meson/postinstall.py
> +    patchShebangs build-aux/meson/postinstall.py
> +  '';
> +

More commonly the phases overrides are in the bottom, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
