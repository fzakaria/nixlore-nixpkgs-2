From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: prevent Makefile from seeing /etc/debian_version
Date: Tue, 12 Apr 2022 02:45:33 +0000
Message-ID: <164069.rc847894862@nixpkgs.nixlore.dev>
In-Reply-To: <164069.rc847793231@nixpkgs.nixlore.dev>
References: <164069@nixpkgs.nixlore.dev> <164069.rc847793231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164069#discussion_r847894862
X-GitHub-Login: ghost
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

No; if it exists on the host filesystem.

Of course, the sandbox is supposed to prevent it from being visible; I've updated the comment to clarify this.
