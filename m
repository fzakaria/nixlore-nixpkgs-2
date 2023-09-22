From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qhyccd_sdk: init at 23.09.06
Date: Fri, 22 Sep 2023 19:30:30 +0000
Message-ID: <254714.rc1334750079@nixpkgs.nixlore.dev>
In-Reply-To: <254714.rc1324283952@nixpkgs.nixlore.dev>
References: <254714@nixpkgs.nixlore.dev> <254714.rc1324283952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254714#discussion_r1334750079
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhyccd_sdk/package.nix b/pkgs/by-name/qh/qhyccd_sdk/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    mkdir -p $out/sbin
> +
> +    substituteInPlace ./install.sh ./distclean.sh ./uninstall.sh \
> +      --replace /lib/udev $out/lib/udev \
> +      --replace /etc/udev $out/etc/udev \
> +      --replace "cp -a sbin/fxload" "# cp -a /sbin/fxload" \
> +      --replace /usr/local $out/usr/local \

This is unusual. Nixpkgs does not replicate `/usr/local/`, it just uses `/usr`.
