From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: init at 1.2
Date: Wed, 09 Aug 2023 19:27:08 +0000
Message-ID: <248147.rc1289101579@nixpkgs.nixlore.dev>
In-Reply-To: <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
References: <248147@nixpkgs.nixlore.dev> <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248147#discussion_r1289101579
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waypaper/default.nix b/pkgs/applications/misc/waypaper/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      GUI wallpaper setter for Wayland-based window managers that works as a frontend for popular backends like swaybg and swww.
> +
> +      If wallpaper does not change, make sure that swaybg or swww is installed.
> +    '';
> +    homepage = "https://github.com/anufrievroman/waypaper";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ totalchaos ];
> +  };

Actually looking at OfBorg attempting to build this on macOS, this should prolly be limited to Linux (even if it builds on Darwin, I don't think there's any use for it on there):
```suggestion
    platforms = platforms.linux;
  };
```
