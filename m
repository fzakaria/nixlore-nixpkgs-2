From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Sun, 06 Aug 2023 14:57:46 +0000
Message-ID: <237978.c1666887288@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1666887288
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is interested, I decided to pass the flag for disabling the gpu directly to the package and override its attribute set.

This assumes that passing `--disable-gpu`  to `code` solves the issue for you.

```nix
let
  vscode-override = with pkgs; (vscode.overrideAttrs
    (oldAttrs: rec {
      preFixup = oldAttrs.preFixup + ''
      
        gappsWrapperArgs+=(
          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--disable-gpu}}"
        )
      '';
    }));
in
```

Not sure this will work for everyone and I hope I didn't break anything in monkeypatching this in this way, but it starts again even when I click on the desktop icon in Gnome now. Which is nice :smile:
