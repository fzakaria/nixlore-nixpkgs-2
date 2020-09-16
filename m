From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thermald: 2.2 -> 2.3
Date: Wed, 16 Sep 2020 10:27:31 +0000
Message-ID: <97469.rc489332638@nixpkgs.nixlore.dev>
In-Reply-To: <97469.patch.5cae66cb841d@nixpkgs.nixlore.dev>
References: <97469@nixpkgs.nixlore.dev> <97469.patch.5cae66cb841d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97469#discussion_r489332638
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/thermald/default.nix b/pkgs/tools/system/thermald/default.nix
> @@ -1,26 +1,48 @@
> [...]
> +    upower
> +  ];
>  
> -  preConfigure = ''
> -    export PKG_CONFIG_PATH="${dbus.dev}/lib/pkgconfig:$PKG_CONFIG_PATH"
> -    ./autogen.sh
> -  '';
> +  preConfigure = "./autogen.sh";

This will make configure run twice:

https://github.com/intel/thermal_daemon/blob/a86a9fc1bbc3d44c452adf69a0e2a8df8933e165/autogen.sh#L15-L17
