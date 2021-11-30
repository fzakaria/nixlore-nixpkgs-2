From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbimager: init at 1.0.8
Date: Tue, 30 Nov 2021 18:33:07 +0000
Message-ID: <147197.rc759555999@nixpkgs.nixlore.dev>
In-Reply-To: <147197.patch.f2bb2d0c3bc6@nixpkgs.nixlore.dev>
References: <147197@nixpkgs.nixlore.dev> <147197.patch.f2bb2d0c3bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147197#discussion_r759555999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbimager/default.nix b/pkgs/tools/misc/usbimager/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = lib.optionals withUdisks [ udisks glib ]
> +    ++ lib.optional (!withLibui) libX11
> +    ++ lib.optional withLibui gtk3;
> +    # libui is bundled with the source of usbimager as a compiled static libary
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
