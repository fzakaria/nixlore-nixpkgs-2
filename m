From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: fix app_id by moving bin/.plasmashell-wrapped to
Date: Thu, 23 Sep 2021 20:48:04 +0000
Message-ID: <139213.rc715141413@nixpkgs.nixlore.dev>
In-Reply-To: <139213.rc715083804@nixpkgs.nixlore.dev>
References: <139213@nixpkgs.nixlore.dev> <139213.rc715083804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139213#discussion_r715141413
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
> @@ -59,6 +59,13 @@ mkDerivation {
>        --replace 'query_qmake(QtBinariesDir QT_INSTALL_BINS)' 'set(QtBinariesDir "${lib.getBin qttools}/bin")'
>    '';
>  
> +  postFixup = ''

This will break programs, as stated here: https://github.com/NixOS/nixpkgs/commit/9deb7f8aae431ed7725cfaa13edf8645d19d91f2#diff-b8b59bce5985691f69d9ba73cc1ac4125f023ca1e6d8f5364fedffabf64fb3a2 (There was attempt to do same as you propose previously)
