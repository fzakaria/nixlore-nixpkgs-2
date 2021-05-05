From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minipro: init at 0.5
Date: Wed, 05 May 2021 06:12:28 +0000
Message-ID: <121766.rc626273841@nixpkgs.nixlore.dev>
In-Reply-To: <121766.patch.ffaa5312395e@nixpkgs.nixlore.dev>
References: <121766@nixpkgs.nixlore.dev> <121766.patch.ffaa5312395e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121766#discussion_r626273841
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/minipro/default.nix b/pkgs/tools/misc/minipro/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [ pkg-config which ];
> +  buildInputs = [ libusb1 ];
> +  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" "CC=cc" ];
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/DavidGriffith/minipro";
> +    description = "An open source program for controlling the MiniPRO TL866xx series of chip programmers";
> +    license = licenses.gpl3;

The license looks like [`GPLv3+`](https://gitlab.com/DavidGriffith/minipro/-/blob/master/ihex.c#L6-9).

```suggestion
    license = licenses.gpl3Plus;
```
