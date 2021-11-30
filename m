From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbimager: init at 1.0.8
Date: Tue, 30 Nov 2021 18:33:21 +0000
Message-ID: <147197.rc759556172@nixpkgs.nixlore.dev>
In-Reply-To: <147197.patch.f2bb2d0c3bc6@nixpkgs.nixlore.dev>
References: <147197@nixpkgs.nixlore.dev> <147197.patch.f2bb2d0c3bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147197#discussion_r759556172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbimager/default.nix b/pkgs/tools/misc/usbimager/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      -e 's|install -m 2755 -g $(GRP)|install |g' Makefile
> +  '';
> +
> +  dontConfigure = true;
> +
> +  makeFlags =  [ "PREFIX=$(out)" ]
> +    ++ lib.optional (withLibui) "USE_LIBUI=yes"
> +    ++ lib.optional (withUdisks) "USE_UDISKS2=yes";

```suggestion
    ++ lib.optional withLibui "USE_LIBUI=yes"
    ++ lib.optional withUdisks "USE_UDISKS2=yes";
```
those are optional
