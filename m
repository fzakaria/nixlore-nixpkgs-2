From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beauty-line-icon-theme: init at 0.0.1
Date: Thu, 04 Mar 2021 15:50:07 +0000
Message-ID: <114436.rc587585795@nixpkgs.nixlore.dev>
In-Reply-To: <114436.rc587458109@nixpkgs.nixlore.dev>
References: <114436@nixpkgs.nixlore.dev> <114436.rc587458109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114436#discussion_r587585795
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/beauty-line-icon-theme/default.nix b/pkgs/data/icons/beauty-line-icon-theme/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    name   = "${pname}-${version}";
> +    url    = "https://github.com/gvolpe/BeautyLine/releases/download/${version}/BeautyLine.tar.gz";
> +    sha256 = "0s9zpxh8s93awnkw30xnxmpnqsw6wx1fvyvjh33fs3r40vv7lxgg";
> +  };
> +
> +  nativeBuildInputs = [ gtk3 ];
> +
> +  propagatedBuildInputs = [ gnome-icon-theme hicolor-icon-theme ];

`ubuntu-themes` provides `ubuntu-mono-light` and `ubuntu-mono-dark`, but not `ubuntu-mono` :)

I think you can add a comment explaining that this parent theme is missing, and do not worry too much about it now. If eventually it becomes packaged, one can go back and update this package to include it.

Parent themes are useful when an icon is not available in the primary theme. It is then searched in the parent themes, in the order they appear in `index.theme`. This theme already have plenty of parent themes.
