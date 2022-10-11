From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Tue, 11 Oct 2022 13:52:19 +0000
Message-ID: <191357.rc992357398@nixpkgs.nixlore.dev>
In-Reply-To: <191357.rc992301035@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev> <191357.rc992301035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#discussion_r992357398
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-bigscreen.nix b/pkgs/desktops/plasma-5/plasma-bigscreen.nix
> @@ -0,0 +1,48 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace bin/plasma-bigscreen-wayland.in \
> +      --replace @KDE_INSTALL_FULL_LIBEXECDIR@ "${plasma-workspace}/libexec"
> +  '';
> +
> +  preFixup = ''
> +    wrapQtApp $out/bin/plasma-bigscreen-x11
> +    wrapQtApp $out/bin/plasma-bigscreen-wayland

Yes, they're shell scripts.
