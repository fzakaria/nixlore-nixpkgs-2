From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Thu, 26 Oct 2023 09:51:33 +0000
Message-ID: <260580.rc1372897082@nixpkgs.nixlore.dev>
In-Reply-To: <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1372897082
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -1,111 +1,167 @@
> [...]
> -    maintainers = with lib.maintainers; [ jagajaga ];
> -  };
> +          mv $out/usr/share $out/share
> +          rm -rf $out/usr
> +
> +          # Fix the desktop link
> +          substituteInPlace $out/share/applications/viber.desktop \
> +            --replace /opt/viber/Viber Viber \

```suggestion
            --replace /opt/viber/Viber $out/bin/Viber \
```
