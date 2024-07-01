From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Mon, 01 Jul 2024 18:38:52 +0000
Message-ID: <251706.rc1661413827@nixpkgs.nixlore.dev>
In-Reply-To: <251706.patch.c64c719eac36@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev> <251706.patch.c64c719eac36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#discussion_r1661413827
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8006,15 +8006,13 @@ with pkgs;
> [...]
>    fcitx5-bamboo = callPackage ../tools/inputmethods/fcitx5/fcitx5-bamboo.nix { };
>  
> -  fcitx5-mozc = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-mozc.nix {
> -    abseil-cpp = abseil-cpp.override {
> -      cxxStandard = "17";
> -    };
> -  };
> +  fcitx5-mozc = callPackage ../tools/inputmethods/fcitx5/fcitx5-mozc.nix { };

I think the by-name check won't allow this anymore, it will probably trigger on the next commit. Do you think you could move it to `pkgs/by-name`?
