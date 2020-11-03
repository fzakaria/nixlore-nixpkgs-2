From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orc: 0.4.29 -> 0.4.32
Date: Tue, 03 Nov 2020 10:57:41 +0000
Message-ID: <102529.rc516581362@nixpkgs.nixlore.dev>
In-Reply-To: <102529.rc516397490@nixpkgs.nixlore.dev>
References: <102529@nixpkgs.nixlore.dev> <102529.rc516397490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102529#discussion_r516581362
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/orc/default.nix b/pkgs/development/compilers/orc/default.nix
> @@ -1,23 +1,31 @@
> [...]
> -    sha256 = "1cisbbn69p9c8vikn0nin14q0zscby5m8cyvzxyw2pjb2kwh32ag";
> +    url = "https://gstreamer.freedesktop.org/src/orc/${pname}-${version}.tar.xz";
> +    sha256 = "1w0qmyj3v9sb2g7ff39pp38b9850y9hyy0bag26ifrby5f7ksvm6";
>    };
>  
> -  outputs = [ "out" "dev" ];
> +  outputs = [ "out" "dev" ]
> +     ++ optional buildDevDoc "devdoc"

`doc` also exists (and is more common), but `devdoc` is one of the other "magic" output names in nixpkgs: https://nixos.org/manual/nixpkgs/stable/#multiple-output-file-type-groups , namely gtk-doc puts its stuff there if it exists, otherwise it's completely removed later in the build.
