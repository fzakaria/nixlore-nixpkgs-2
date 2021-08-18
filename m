From: "nikolaiam" <nikolaiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Wed, 18 Aug 2021 11:55:19 +0000
Message-ID: <107233.c901051124@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-901051124
X-GitHub-Login: nikolaiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! Now I seem to able to share a window with 
```nix
  nixpkgs.overlays = [
    (self: super:
    {
   zoomUsFixed = pkgs.zoom-us.overrideAttrs (old: {
      postFixup = old.postFixup + ''
        wrapProgram $out/bin/zoom-us --unset XDG_SESSION_TYPE
      '';});
   zoom = pkgs.zoom-us.overrideAttrs (old: {
      postFixup = old.postFixup + ''
        wrapProgram $out/bin/zoom --unset XDG_SESSION_TYPE
      '';});
      }
      )
  ];
```
and 
```nix
  environment.systemPackages = with pkgs; [
    zoom
  ];
```
in my configuration.nix, but the option for sharing the desktop simultaneously disappeared. But at least I now have both options :) Thank you!
