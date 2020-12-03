From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.48.2
Date: Thu, 03 Dec 2020 14:34:19 +0000
Message-ID: <96368.rc535277926@nixpkgs.nixlore.dev>
In-Reply-To: <96368.rc535002373@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev> <96368.rc535002373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368#discussion_r535277926
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  dontPatchELF = true;
> +
> +  unpackPhase = ''
> +      dpkg --fsys-tarfile $src | tar --extract
> +      rm -rf usr/share/lintian
> +  '';
> +
> +  installPhase = ''

 Ah, that makes sense.
