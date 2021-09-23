From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: fix app_id by moving bin/.plasmashell-wrapped to
Date: Thu, 23 Sep 2021 19:17:20 +0000
Message-ID: <139213.rc715083804@nixpkgs.nixlore.dev>
In-Reply-To: <139213.patch.50b663f754d8@nixpkgs.nixlore.dev>
References: <139213@nixpkgs.nixlore.dev> <139213.patch.50b663f754d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139213#discussion_r715083804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
> @@ -59,6 +59,13 @@ mkDerivation {
>        --replace 'query_qmake(QtBinariesDir QT_INSTALL_BINS)' 'set(QtBinariesDir "${lib.getBin qttools}/bin")'
>    '';
>  
> +  postFixup = ''

Can't we add argv0 to makeWrapper?

Also this needs a comment.
