From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Tue, 11 Jul 2023 12:40:41 +0000
Message-ID: <239378.rc1259676557@nixpkgs.nixlore.dev>
In-Reply-To: <239378@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1259676557
X-GitHub-Login: SuperSandro2000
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

I am not sure if windows support even would work in nixpkgs
