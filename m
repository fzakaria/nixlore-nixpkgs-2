From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: fix app_id by moving bin/.plasmashell-wrapped to
Date: Thu, 23 Sep 2021 19:22:37 +0000
Message-ID: <139213.rc715087369@nixpkgs.nixlore.dev>
In-Reply-To: <139213.rc715083804@nixpkgs.nixlore.dev>
References: <139213@nixpkgs.nixlore.dev> <139213.rc715083804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139213#discussion_r715087369
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
> @@ -59,6 +59,13 @@ mkDerivation {
>        --replace 'query_qmake(QtBinariesDir QT_INSTALL_BINS)' 'set(QtBinariesDir "${lib.getBin qttools}/bin")'
>    '';
>  
> +  postFixup = ''

the exec already has -a but for some reason (atleast) wayland programs dont honor it always 
```
exec -a "$0" "/nix/store/xpabq70sg4sjpzxz0755sbrmqrwq2q6z-plasma-workspace-5.22.4/bin/.plasmashell-wrapped"  "$@"
```

see this [comment](https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-926084703) for what i think would be a good solution for all programs
