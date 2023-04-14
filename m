From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-system-monitor-qt: init at 1.5
Date: Fri, 14 Apr 2023 01:18:58 +0000
Message-ID: <202844.rc1166177052@nixpkgs.nixlore.dev>
In-Reply-To: <202844.rc1166093796@nixpkgs.nixlore.dev>
References: <202844@nixpkgs.nixlore.dev> <202844.rc1166093796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202844#discussion_r1166177052
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvidia-system-monitor-qt/default.nix b/pkgs/tools/system/nvidia-system-monitor-qt/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    icon = "qnvsm";
> +    exec = "qnvsm";
> +    categories = [
> +      "System"
> +      "Utility"
> +      "Qt"
> +    ];
> +  };

None of them are quite right for Nix. The DEB and RPM versions hardcode the binary path, and the Flatpak uses a different icon name.

I figured it would be simpler to recreate the file than worry about patching things like these.
