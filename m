From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sfwbar: init at `v1.0_beta11`
Date: Mon, 15 May 2023 14:39:04 +0000
Message-ID: <232048.rc1193941439@nixpkgs.nixlore.dev>
In-Reply-To: <232048.rc1193902848@nixpkgs.nixlore.dev>
References: <232048@nixpkgs.nixlore.dev> <232048.rc1193902848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232048#discussion_r1193941439
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sfwbar/default.nix b/pkgs/applications/misc/sfwbar/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    libmpdclient
> +    libxkbcommon
> +  ];
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;
> +    description = "A flexible taskbar application for wayland compositors, designed with a stacking layout in mind";
> +    platforms = ["x86_64-linux"];

Usually we just put `platforms.linux` and see if ofborg can build it on aarch64, you can trigger a build with e.g. `@ofborg build sfwbar` :man_shrugging: It is really rare for native GTK C application to fail to launch on specific arch in run-time to me
