From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj430w-cupswrapper: init at 3.0.0-1
Date: Wed, 28 Sep 2022 22:35:59 +0000
Message-ID: <123305.rc982914964@nixpkgs.nixlore.dev>
In-Reply-To: <123305.patch.a60a3555ce42@nixpkgs.nixlore.dev>
References: <123305@nixpkgs.nixlore.dev> <123305.patch.a60a3555ce42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123305#discussion_r982914964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    --replace /opt "${mfcj430wlpr}/opt" \
> +    --replace /usr "${mfcj430wlpr}/usr" \
> +    --replace /etc "$out/etc"
> +
> +    substituteInPlace $WRAPPER \
> +    --replace "\`cp " "\`cp -p " \
> +    --replace "\`mv " "\`cp -p "
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace cupswrapper/cupswrappermfcj430w \
    --replace /opt "${mfcj430wlpr}/opt" \
    --replace /usr "${mfcj430wlpr}/usr" \
    --replace /etc "$out/etc" \
    --replace "\`cp " "\`cp -p " \
    --replace "\`mv " "\`cp -p "
  '';
```
