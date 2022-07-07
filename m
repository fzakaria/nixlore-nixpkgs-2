From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookletimposer: add new package
Date: Thu, 07 Jul 2022 15:36:26 +0000
Message-ID: <176272.rc916017604@nixpkgs.nixlore.dev>
In-Reply-To: <176272.patch.4950cb01e533@nixpkgs.nixlore.dev>
References: <176272@nixpkgs.nixlore.dev> <176272.patch.4950cb01e533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176272#discussion_r916017604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/bookletimposer/default.nix b/pkgs/applications/office/bookletimposer/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  patches = [ ./i18n.patch ./configdir.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'intltool-extract' '${intltool}/bin/intltool-extract' \
> +      --replace 'pandoc' '${pandoc}/bin/pandoc'
> +  '';

Please put the tools into nativeBuildInputs instead which works with cross compiling.
