From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] savvycan: init at v208
Date: Fri, 14 Apr 2023 14:22:01 +0000
Message-ID: <226008.rc1166902182@nixpkgs.nixlore.dev>
In-Reply-To: <226008.patch.feb891893453@nixpkgs.nixlore.dev>
References: <226008@nixpkgs.nixlore.dev> <226008.patch.feb891893453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226008#discussion_r1166902182
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/savvycan/default.nix b/pkgs/applications/networking/sniffers/savvycan/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeBuildInputs = [ qmake wrapQtAppsHook ];
> +
> +  meta = with lib; {
> +    description = "QT based cross platform canbus tool";
> +    homepage = "https://savvycan.com/";
> +    changelog = "https://github.com/collin80/SavvyCAN/releases/tag/${version}";
> +    maintainers = with maintainers; [ simoneruffini ];
> +    platforms = platforms.x86_64;

Let's try arm too, upstream says it's supported https://github.com/collin80/SavvyCAN/issues/127#issuecomment-363459170 https://github.com/collin80/SavvyCAN/issues/234#issuecomment-607506820

```suggestion
    platforms = platforms.all;
```
