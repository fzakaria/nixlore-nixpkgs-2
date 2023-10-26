From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Thu, 26 Oct 2023 14:58:12 +0000
Message-ID: <260580.rc1373319810@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1372954224@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1372954224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1373319810
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -1,111 +1,167 @@
> [...]
> +            (callPackage unwrappedPackage { })
> +            # needed because of hard-coded lookup to /usr/share/X11/xkb
> +            xorg.xkeyboardconfig
> +            # needed because of hard-coded lookup to /usr/share/fonts
> +            open-fonts
> +            # needed for xdg-mime - improves startup time
> +            xdg-utils
> +          ];

Is this valid? targetPkgs seems to be a function taking pkgs as an argument. I believe this is to handle x86_64 vs x86.
