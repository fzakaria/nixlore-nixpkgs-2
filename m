From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlxmirror: init at 2023-07-05
Date: Mon, 28 Aug 2023 00:16:46 +0000
Message-ID: <250992.rc1306761625@nixpkgs.nixlore.dev>
In-Reply-To: <250992.rc1306707136@nixpkgs.nixlore.dev>
References: <250992@nixpkgs.nixlore.dev> <250992.rc1306707136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250992#discussion_r1306761625
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlxmirror/default.nix b/pkgs/tools/wayland/wlxmirror/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, wayland
> +, libglvnd
> +, glfw-wayland
> +}:
> +
> +buildDotnetModule {
> +  pname = "wlxmirror";
> +  version = "2023-07-05";

@SuperSandro2000 you can't do that in buildDotnetModule, it causes it to fail, saying it's an invalid version

`> /nix/store/nldnia8a13619bmyrb3y8npcyrzxzh42-dotnet-sdk-6.0.412/sdk/6.0.412/NuGet.targets(132,5): error : 'unstable-2023-07-05' is not a valid version string. (Parameter 'value') [/build/source/WlxMirror.sln]`
