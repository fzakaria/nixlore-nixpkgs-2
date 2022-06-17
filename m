From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-commander: unstable-2021-08-05 -> 2.37.3
Date: Fri, 17 Jun 2022 19:38:14 +0000
Message-ID: <176473.rc900456944@nixpkgs.nixlore.dev>
In-Reply-To: <176473.patch.7dc14475ce5f@nixpkgs.nixlore.dev>
References: <176473@nixpkgs.nixlore.dev> <176473.patch.7dc14475ce5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176473#discussion_r900456944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
> @@ -1,38 +1,63 @@
> [...]
> +      -e '/asyncio/d' \
> +      -e '/datetime/d' \
> +      setup.cfg requirements.txt
>  
> -    runHook postInstall
> +    # Dependencies not correctly detected
> +    sed -i \
> +      -e '/dbus-python/d' \

Isn't this just dbus?
