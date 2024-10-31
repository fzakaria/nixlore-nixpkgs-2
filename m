From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Audacity` playback cursor doesn't get updated when running under Wayland
Date: Thu, 31 Oct 2024 18:06:42 +0000
Message-ID: <238910.c2450518026@nixpkgs.nixlore.dev>
In-Reply-To: <238910@nixpkgs.nixlore.dev>
References: <238910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238910#issuecomment-2450518026
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add something like these—

https://github.com/NixOS/nixpkgs/blob/e99719836d6a3aff0cf4b601339427e2cd91404c/pkgs/by-name/gm/gmrun/package.nix#L29-L32

https://github.com/NixOS/nixpkgs/blob/e99719836d6a3aff0cf4b601339427e2cd91404c/pkgs/applications/graphics/viewnior/default.nix#L49-L53

—with an override:

```nix
# Work around NixOS/nixpkgs#238910
audacity = pkgs.audacity.overrideAttrs (a: {
  preFixup = a.preFixup or "" + ''
    gappsWrapperArgs+=(--set-default GDK_BACKEND x11)
  '';
});
```
