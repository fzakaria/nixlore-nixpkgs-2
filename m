From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hidpi: Harmonise default with documented recommendations
Date: Mon, 06 Mar 2023 19:13:26 +0000
Message-ID: <194594.rc1126913562@nixpkgs.nixlore.dev>
In-Reply-To: <194594.rc1125434078@nixpkgs.nixlore.dev>
References: <194594@nixpkgs.nixlore.dev> <194594.rc1125434078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194594#discussion_r1126913562
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/hidpi.nix b/nixos/modules/hardware/video/hidpi.nix
> @@ -12,11 +12,11 @@ with lib;
> [...]
> -    # Grayscale anti-aliasing for fonts
> -    fonts.fontconfig.antialias = mkDefault true;
> -    fonts.fontconfig.subpixel = {
> -      rgba = mkDefault "none";
> -      lcdfilter = mkDefault "none";
> +    # Disable font anti-aliasing, hinting, and sub-pixel rendering by default
> +    fonts.fontconfig = {
> +      antialias = mkDefault false;

Which line?  I'm not seeing in my usual editor (Emacs with `nix-mode`, enabled `whitespace-mode` to check) nor with `nano` in its default config... but `grep` seems to report some?  ^^'

```shell
$ grep -E '\w$' -- nixos/modules/hardware/video/hidpi.nix
    # Needed when typing in passwords for full disk encryption
    # Disable font anti-aliasing, hinting, and sub-pixel rendering by default
    # TODO Find reasonable defaults X11 & wayland
```

Using `sed` to get rid of it also removed the last character of each of those lines, so I suspect there might be some "funny" codepoints in there, I'll check that shortly  >_>'
