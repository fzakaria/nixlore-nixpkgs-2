From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xviewer: init at 2.8.3
Date: Sat, 30 Jan 2021 22:04:30 +0000
Message-ID: <111292.rc567325744@nixpkgs.nixlore.dev>
In-Reply-To: <111292.rc567311170@nixpkgs.nixlore.dev>
References: <111292@nixpkgs.nixlore.dev> <111292.rc567311170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111292#discussion_r567325744
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xviewer/default.nix b/pkgs/desktops/cinnamon/xviewer/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    libxml2
> +    shared-mime-info
> +    xapps
> +    lcms2
> +  ];
> +
> +  postAutoreconf = ''
> +    substituteInPlace configure --replace /usr/bin/file "${file}/bin/file"

It is indeed not necessary. I just saw configure tried to use file and precautiously patched it. If that happens in other builds too maybe this is something to be patched in autoconf/automake?
