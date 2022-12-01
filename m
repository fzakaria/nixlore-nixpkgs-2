From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: huge rewrite/refactor
Date: Thu, 01 Dec 2022 06:37:44 +0000
Message-ID: <198040.c1333280915@nixpkgs.nixlore.dev>
In-Reply-To: <198040@nixpkgs.nixlore.dev>
References: <198040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198040#issuecomment-1333280915
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes here's a sample config we use:

```nix
 services.mattermost = {
    enable = true;
    listenAddress = "0.0.0.0:8065";
    mutableConfig = true;
    preferNixConfig = true;
    extraConfig.PluginSettings.AutomaticPrepackagedPlugins = false;

    plugins = [
      (pkgs.stdenv.mkDerivation rec {
        version = "2.1.0";
        name = "mattermost-plugin-giphy";
        src = pkgs.fetchurl {
          url = "https://github.com/moussetc/mattermost-plugin-giphy/releases/download/v${version}/com.github.moussetc.mattermost.plugin.giphy-${version}.tar.gz";
          sha256 = "0i0jazihzvsf2as3lc0x8xpff2hd9j4kn4cxa3qv2gp4shxfnqaj";
        };
        installPhase = ''
          rm -f public/powered-by-giphy.png
          cp ${./mattermost/powered-by-nixos.png} public/powered-by-giphy.png
          ${pkgs.pngcrush}/bin/pngcrush -rem alla -ow -brute public/powered-by-giphy.png
          tar czf $out .
        '';
      })
      (pkgs.fetchurl {
        url = "https://github.com/wbernest/mattermost-plugin-rssfeed/releases/download/0.2.5/rssfeed-0.2.5.tar.gz";
        sha256 = "0kx5q0s3dkvv974c5zj89g6dr5i7glahfxsmbd5718w084gmgd5j";
      })
      # old version of plugin do to us not using MM 7+ yet
      (pkgs.fetchurl {
        url = "https://github.com/mattermost/focalboard/releases/download/v0.15.0/mattermost-plugin-focalboard.tar.gz";
        sha256 = "1l887qd5ancxc0rqc2ljwv2ah2fpfa90h7s1xi054njilwxfsh1c";
      })
    ];
  };
```

This demonstrates both plugins and doing a bit of fiddling with the install phase of one of them to override an image. This is an extracted service that we package up in a nix container and ZFS volume elsewhere, but this sample config should illustrate how to use plugins.
