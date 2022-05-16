From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprland: init at 0.6.0beta
Date: Mon, 16 May 2022 21:38:31 +0000
Message-ID: <169960.rc874179868@nixpkgs.nixlore.dev>
In-Reply-To: <169960.patch.4979af055282@nixpkgs.nixlore.dev>
References: <169960@nixpkgs.nixlore.dev> <169960.patch.4979af055282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169960#discussion_r874179868
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprland/default.nix b/pkgs/applications/window-managers/hyprland/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  postPatch = ''
> +    make config
> +  '';
> +
> +  postBuild = ''
> +    pushd ../hyprctl
> +    g++ -std=c++20 -w ./main.cpp -o ./hyprctl
> +    popd

I haven't tested it but it looks like we can use `make all` instead?: https://github.com/vaxerski/Hyprland/blob/f09de365d5214ea73e6578bd7a72e6c16740b6a0/Makefile#L93 (the Makefile could be improved in general - just in case you're interested to send patches upstream).
