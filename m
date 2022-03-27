From: "vsuharnikov" <vsuharnikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nyxt: inability to load URLs
Date: Sun, 27 Mar 2022 10:40:12 +0000
Message-ID: <150412.c1079902383@nixpkgs.nixlore.dev>
In-Reply-To: <150412@nixpkgs.nixlore.dev>
References: <150412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150412#issuecomment-1079902383
X-GitHub-Login: vsuharnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnrichardrinehart This configuration works for me:
```
# Don't forget to run:
# nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs-unstable && nix-channel --update
let
  pkgsUnstable = import <nixpkgs-unstable> {};
  # 2.0.0 doesn't work: https://github.com/NixOS/nixpkgs/issues/150412
  # Also we need to specify WEBKIT_FORCE_SANDBOX for 2.2.3, see https://github.com/atlas-engineer/nyxt/iss
ues/1840#issuecomment-955624133
  patchedNyxt = pkgsUnstable.nyxt.overrideAttrs (old: {
    buildInputs = old.buildInputs or [] ++ [ pkgs.makeWrapper ];
    installPhase = ''
    mkdir -p $out/share/applications/
    sed "s/VERSION/$version/" $src/lib/common-lisp/nyxt/assets/nyxt.desktop > $out/share/applications/nyxt
.desktop
    for i in 16 32 128 256 512; do
      mkdir -p "$out/share/icons/hicolor/''${i}x''${i}/apps/"
      cp -f $src/lib/common-lisp/nyxt/assets/nyxt_''${i}x''${i}.png "$out/share/icons/hicolor/''${i}x''${i
}/apps/nyxt.png"
    done
    mkdir -p $out/bin && makeWrapper $src/bin/nyxt $out/bin/nyxt \
      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${old.GST_PLUGIN_SYSTEM_PATH_1_0}" \
      --prefix WEBKIT_FORCE_SANDBOX : "0" \
      --argv0 nyxt "''${gappsWrapperArgs[@]}"
  '';
  });
in
{
// use patchedNyxt, e.g.
//  home-manager.users.someuser = { pkgs, ... }: {
//    home.packages = [
//      patchedNyxt
//    ];
```
I'm new to nixos and nyxt. So I think, there must be a better way.
