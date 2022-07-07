From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookletimposer: add new package
Date: Thu, 07 Jul 2022 16:11:55 +0000
Message-ID: <176272.rc916054545@nixpkgs.nixlore.dev>
In-Reply-To: <176272.rc916017604@nixpkgs.nixlore.dev>
References: <176272@nixpkgs.nixlore.dev> <176272.rc916017604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176272#discussion_r916054545
X-GitHub-Login: necessarily-equal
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

Interestingly enough I remembered it didn't work and I had to do it. It seems like adding it to `nativeBuildInputs` is actually enough for python to find it.
