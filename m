From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: prevent Makefile from seeing /etc/debian_version
Date: Mon, 11 Apr 2022 22:32:53 +0000
Message-ID: <164069.rc847793231@nixpkgs.nixlore.dev>
In-Reply-To: <164069.patch.349674544e99@nixpkgs.nixlore.dev>
References: <164069@nixpkgs.nixlore.dev> <164069.patch.349674544e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164069#discussion_r847793231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
> @@ -55,6 +55,11 @@ mkDerivation rec {
>    ] ++ lib.optional withGui qtbase
>      ++ lib.optional stdenv.isDarwin libiconv;
>  
> +  # if /etc/debian_version exists, recoll passes the unsupported --install-layout=deb option to setup.py
> +  preInstall = ''

Exists that file in the source tarball? If so we should do this in postpatch.
