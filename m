From: "tuxinaut" <tuxinaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes with NIXOS_OZONE_WL=1 enabled
Date: Thu, 25 Aug 2022 13:29:43 +0000
Message-ID: <180678.c1227262338@nixpkgs.nixlore.dev>
In-Reply-To: <180678@nixpkgs.nixlore.dev>
References: <180678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180678#issuecomment-1227262338
X-GitHub-Login: tuxinaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested it again with the following command and what should I write... it now works as expected and is stable :tada:

`slack --enable-features=WebRTCPipeWireCapturer %U`

`Home Manager` overlay to make it more convenient.

```
  nixpkgs.overlays = [(
    self: super: {
      slack  = super.slack.overrideAttrs (old: {
        installPhase = old.installPhase + ''
          rm $out/bin/slack

          makeWrapper $out/lib/slack/slack $out/bin/slack \
          --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
          --prefix PATH : ${lib.makeBinPath [pkgs.xdg-utils]} \
          --add-flags "--enable-features=WebRTCPipeWireCapturer %U"
        '';
      });
    };
  )];
```

# Environment

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.2676.b9fd420fa53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(dschaefer): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
