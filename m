From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: init at 0.4.0
Date: Mon, 13 Sep 2021 03:21:38 +0000
Message-ID: <126080.rc706979002@nixpkgs.nixlore.dev>
In-Reply-To: <126080.rc666289601@nixpkgs.nixlore.dev>
References: <126080@nixpkgs.nixlore.dev> <126080.rc666289601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126080#discussion_r706979002
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  mesonFlags = [
> +    # TODO: https://github.com/NixOS/nixpkgs/issues/36468
> +    "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin $out/nobin

Fixed in latest PR, which uses 0.4, which doesn't need these hacks.
