From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueberry: init at 1.3.9
Date: Thu, 13 Aug 2020 14:09:51 +0000
Message-ID: <94819.rc469979630@nixpkgs.nixlore.dev>
In-Reply-To: <94819.patch.83e63e03908c@nixpkgs.nixlore.dev>
References: <94819@nixpkgs.nixlore.dev> <94819.patch.83e63e03908c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94819#discussion_r469979630
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/blueberry/default.nix b/pkgs/tools/bluetooth/blueberry/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    mkdir -p $out
> +    cp -a etc usr/* $out
> +
> +    find $out -type f -exec sed \
> +      -e "s;/usr/bin/pavucontrol;${pavucontrol}/bin/pavucontrol;" \
> +      -e "s;/usr/bin/rfkill;${rfkill}/bin/rfkill;" \
> +      -e "s;/usr/lib/blueberry;$out/lib/blueberry;" \
> +      -e "s;/usr/sbin/rfkill;${rfkill}/bin/rfkill;" \

Should this replace `bt-adapter` with `${bluez-tools}/bin/bt-adapter` too?
