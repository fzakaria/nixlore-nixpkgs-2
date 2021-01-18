From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-mozc: init at 2.26.4220.102
Date: Mon, 18 Jan 2021 13:42:17 +0000
Message-ID: <109735.rc559574549@nixpkgs.nixlore.dev>
In-Reply-To: <109735.rc559505208@nixpkgs.nixlore.dev>
References: <109735@nixpkgs.nixlore.dev> <109735.rc559505208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109735#discussion_r559574549
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
> @@ -0,0 +1,119 @@
> [...]
> +  };
> +  x-ken-all = fetchurl {
> +    url =
> +      "https://osdn.net/projects/ponsfoot-aur/storage/mozc/x-ken-all-${zipcode_rel}.zip";
> +    sha256 = "ExS0Cg3rs0I9IOVbZHLt8UEfk8/LmY9oAHPVVlYuTPw=";
> +  };
> +  breakpad = fetchgit {
> +    url = "https://chromium.googlesource.com/breakpad/breakpad";

I found it's pretty hard to package breakpad neatly. I'm not sure though, this package and its dependencies look secretly ship libraries. I'm not familiar with C infrastructure, and maybe I need some help :(

BTW, I don't think other packages would depend on this, so I don't have strong feelings about that.
