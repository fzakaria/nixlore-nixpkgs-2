From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Wed, 12 Jul 2023 16:13:36 +0000
Message-ID: <239378.rc1261416454@nixpkgs.nixlore.dev>
In-Reply-To: <239378.rc1259676557@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev> <239378.rc1259676557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1261416454
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/yandexcloud-cli/default.nix b/pkgs/tools/admin/yandexcloud-cli/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +        else if platform.isx86_32 then "386"
> +        else throwSystem;
> +      os =
> +        if platform.isLinux then "linux"
> +        else if platform.isDarwin then "darwin"
> +        else if platform.isWindows then "windows"
> +        else throwSystem;
> +      bin = "yc${lib.optionalString platform.isWindows ".exe"}";

Well, it works, `NIXPKGS_ALLOW_UNFREE=1 nix-build -A pkgsCross.mingwW64.yandexcloud-cli`

But yeah, that probably doesn’t make much sense, removed it.
