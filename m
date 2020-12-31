From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbe: init at 1.0.0
Date: Thu, 31 Dec 2020 15:26:25 +0000
Message-ID: <107892.c752987827@nixpkgs.nixlore.dev>
In-Reply-To: <107892@nixpkgs.nixlore.dev>
References: <107892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107892#issuecomment-752987827
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres: Consider it done.

I'm looking at [st's default.nix](https://github.com/NixOS/nixpkgs/blob/066bf7dd5d1388deedef8b66095f766582c8fbcf/pkgs/applications/terminal-emulators/st/default.nix) and am thinking. Could it be a good idea to have an `extraLibs` as well? Some patches will probably require more build dependencies. [This one](https://github.com/dudik/herbe/pull/21) does, for example. I could get it building anyways by just overriding the `buildInputs`:


    {
      packageOverrides = pkgs: rec {
        herbe = pkgs.herbe.overrideAttrs (attrs: {
          patches = attrs.patches ++ [ /home/wishfort36/21.diff ];
          buildInputs = attrs.buildInputs ++ [ pkgs.xorg.libXrandr ];
        });
      };
    }

and rebuilding, but it doesn't exactly feel "correct" per se. I guess the same would go for overriding the `prePatch` or `postPatch` to get your own config file handled by Nix (for example to set a systemwide colourscheme in Nix), but having a `patches` feels like it would go hand in hand with an `extraLibs`.
