From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom-allusive: init for 0.3.1
Date: Tue, 03 Oct 2023 11:20:44 +0000
Message-ID: <258711.rc1343938825@nixpkgs.nixlore.dev>
In-Reply-To: <258711.patch.0b55e764ad79@nixpkgs.nixlore.dev>
References: <258711@nixpkgs.nixlore.dev> <258711.patch.0b55e764ad79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258711#discussion_r1343938825
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/picom-allusive.nix b/pkgs/applications/window-managers/picom/picom-allusive.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-lk4Ll0mi9h3BAqwgOzFQw4WYKnSW9XTl3PjoK2E4WKg=";
> +  };
> +
> +  postInstall = ''
> +    chmod +x $out/bin/picom-trans
> +  '' + oldAttrs.postInstall;
> +
> +  meta = with lib; {

minor nitpick, but nixpkgs is trying to drop the redundant usage of `with lib;` and this could be replaced with lib.licenses and lib.maintainers
