From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprland: init at 0.6.0beta
Date: Tue, 17 May 2022 22:06:03 +0000
Message-ID: <169960.rc875297397@nixpkgs.nixlore.dev>
In-Reply-To: <169960.rc874179868@nixpkgs.nixlore.dev>
References: <169960@nixpkgs.nixlore.dev> <169960.rc874179868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169960#discussion_r875297397
X-GitHub-Login: wozeparrot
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

I didn't want to use `make all` here because it hardcodes `-j 10` and would also pull in ninja as a build dependency
