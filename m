From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] xfce4-screensaver: init at 4.16.0
Date: Tue, 23 Nov 2021 07:46:00 +0000
Message-ID: <146665.rc754861848@nixpkgs.nixlore.dev>
In-Reply-To: <146665.rc754315118@nixpkgs.nixlore.dev>
References: <146665@nixpkgs.nixlore.dev> <146665.rc754315118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146665#discussion_r754861848
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix b/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  configureFlags = [ "--without-console-kit" ];
> +
> +  makeFlags = [ "DBUS_SESSION_SERVICE_DIR=$(out)/etc" ];
> +
> +  meta =  {
> +    description = "Screensaver for Xfce";

I based this on other Xfce packages. Looking more closely, I see that homepage, license, and platform are set in pkgs/desktops/xfce/mkXfceDerivation.nix. However, it appears that file does not set a maintainer, and indeed most Xfce packages are currently maintainerless. What's the standard operating procedure, here? Should I add myself as a maintainer since I'm adding the package? I'm not sure yet how much or little time I'll have to contribute.
