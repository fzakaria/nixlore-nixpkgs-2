From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roundcube: add larry skin
Date: Tue, 03 Sep 2024 21:14:27 +0000
Message-ID: <221445.c2327449019@nixpkgs.nixlore.dev>
In-Reply-To: <221445@nixpkgs.nixlore.dev>
References: <221445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221445#issuecomment-2327449019
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Larry skin was deprecated in RC 1.6.x and there is no separate package for this in nixpkgs.

However, you can quickly hack it back in using something like this:

```nix
let roundcubeSkinLarry = pkgs.stdenv.mkDerivation rec {
      skinName = "larry";
      pname = "roundcube-skin-larry";
      version = "1.6.1";
      src = pkgs.fetchFromGitHub {
        repo = skinName;
        owner = "roundcube";
        rev = version;
        sha256 = "sha256-QoRYKFvqIOJhMdNWi4VLJVbQE91jQmizGBQTlFZ7r64=";
      };
      installPhase = ''
        mkdir -p $out/skins
        cp -r ${src} $out/skins/${skinName}
      '';
    };
```
and then activating using:

```nix
services.roundcube = {
  enable = true;
  package = pkgs.roundcube.withPlugins (plugins: [ roundcubeSkinLarry ]);
  extraConfig = ''
     # ...other configs...
     $config['skins_allowed'] = [ 'elastic', '${roundcubeSkinLarry.skinName}' ];
  '';
};
```

A proper solution would be to add something like `withSkins` though...
