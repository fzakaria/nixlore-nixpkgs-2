From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melpaPackages.telega: Fix build
Date: Sun, 17 Jan 2021 19:00:46 +0000
Message-ID: <109630.rc559223701@nixpkgs.nixlore.dev>
In-Reply-To: <109630.rc559183313@nixpkgs.nixlore.dev>
References: <109630@nixpkgs.nixlore.dev> <109630.rc559183313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109630#discussion_r559223701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
> @@ -341,6 +341,7 @@ let
>          # Telega has a server portion for it's network protocol
>          telega = super.telega.overrideAttrs (old: {
>            buildInputs = old.buildInputs ++ [ pkgs.tdlib ];
> +          nativeBuildInputs = [ external.pkgconfig ];

pkgconfig is an alias to pkg-config which we want to remove in the future and currently we are doing treewide PRs to remove the old alias. See eg #109595. Other packages should be moved away from in the near future and any new addition should not use the old alias.
