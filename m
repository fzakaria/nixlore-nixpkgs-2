From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: fix app_id by moving bin/.plasmashell-wrapped to
Date: Thu, 23 Sep 2021 20:55:16 +0000
Message-ID: <139213.rc715147210@nixpkgs.nixlore.dev>
In-Reply-To: <139213.rc715083804@nixpkgs.nixlore.dev>
References: <139213@nixpkgs.nixlore.dev> <139213.rc715083804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139213#discussion_r715147210
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
> @@ -59,6 +59,13 @@ mkDerivation {
>        --replace 'query_qmake(QtBinariesDir QT_INSTALL_BINS)' 'set(QtBinariesDir "${lib.getBin qttools}/bin")'
>    '';
>  
> +  postFixup = ''

Moving wrapped programs is going to be a huge uphill battle against the current status quo. While I agree it would be the more correct solution, the pragmatic solution, I think, is to maintain some patches as close to the root of the problem as possible, while in parallel the wrappers can be re-thought entirely.
