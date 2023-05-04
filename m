From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 0.7.3 -> 2.1.8
Date: Thu, 04 May 2023 13:23:45 +0000
Message-ID: <208949.rc1185010325@nixpkgs.nixlore.dev>
In-Reply-To: <208949.rc1145650409@nixpkgs.nixlore.dev>
References: <208949@nixpkgs.nixlore.dev> <208949.rc1145650409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208949#discussion_r1185010325
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -1,69 +1,89 @@
> [...]
> +  preBuild = lib.optionalString waylandSupport ''
> +    export NO_X11=true
> +  '';
> +
>    postInstall = ''
>      wrapProgram $out/bin/espanso \
> -      --prefix PATH : ${lib.makeBinPath [ libnotify xclip ]}
> +      --prefix PATH : ${lib.makeBinPath [ libnotify xclip wl-clipboard setxkbmap ]}

I'm not wayland user, maybe @AndersonTorres knows.
