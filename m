From: "compguy284" <compguy284@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: display fixed at 1024x768 on wayland
Date: Mon, 17 Apr 2023 18:11:06 +0000
Message-ID: <181186.c1511857855@nixpkgs.nixlore.dev>
In-Reply-To: <181186@nixpkgs.nixlore.dev>
References: <181186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181186#issuecomment-1511857855
X-GitHub-Login: compguy284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lillecarl i was able to get it working using an overlay.

```
final: prev: {
  qtile-unwrapped = prev.qtile-unwrapped.overrideAttrs (new: old: {
    passthru.providedSessions = ["qtile" "qtile-wayland"];
    postPatch = old.postPatch + ''
      mkdir -p $out/share/wayland-sessions
      mkdir -p $out/share/xsessions
      install resources/qtile.desktop -Dt $out/share/xsessions
      install resources/qtile-wayland.desktop -Dt $out/share/wayland-sessions
    '';
  });
}
```

i also add the following to configuration.nix
`services.xserver.displayManager.sessionPackages = [ pkgs.qtile-unwrapped ];`
