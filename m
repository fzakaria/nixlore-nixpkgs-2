From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-daemon: init at 5.14.122
Date: Sun, 26 Feb 2023 02:12:04 +0000
Message-ID: <217806.rc1118006759@nixpkgs.nixlore.dev>
In-Reply-To: <217806.patch.9ee68d484a44@nixpkgs.nixlore.dev>
References: <217806@nixpkgs.nixlore.dev> <217806.patch.9ee68d484a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217806#discussion_r1118006759
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/dde-daemon/default.nix b/pkgs/desktops/deepin/go-package/dde-daemon/default.nix
> @@ -0,0 +1,229 @@
> [...]
> +}:
> +let
> +  patchList = {
> +    "gesture/config.go" = [
> +      # "/usr/share/dde-daemon/gesture.json"
> +    ];
> +    "appearance/fsnotify.go" = [
> +      [ "/usr/share" "/run/current-system/sw/share" ]

We really shouldn't hardcode `/run/current-system` here, can we patch it to use something like `XDG_DATA_DIRS`
