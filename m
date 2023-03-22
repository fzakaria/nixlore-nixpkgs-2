From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtbase: add patch to fix handling of variable fonts
Date: Wed, 22 Mar 2023 05:18:07 +0000
Message-ID: <222311.rc1144238280@nixpkgs.nixlore.dev>
In-Reply-To: <222311.patch.f4385d6010a6@nixpkgs.nixlore.dev>
References: <222311@nixpkgs.nixlore.dev> <222311.patch.f4385d6010a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222311#discussion_r1144238280
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/noto-fonts-cjk-qt-default-weight.nix b/nixos/tests/noto-fonts-cjk-qt-default-weight.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta.maintainers = with lib.maintainers; [ oxalica ];
> +
> +  nodes.machine = {
> +    imports = [ ./common/x11.nix ];
> +    fonts = {
> +      enableDefaultFonts = false;
> +      fonts = [ pkgs.noto-fonts-cjk-sans ];
> +      fontconfig.defaultFonts.sansSerif = [ "Noto Sans CJK SC Regular" ];

```suggestion
```

Seems I forget to remove this. The script below doesn't use "default fonts" now.
