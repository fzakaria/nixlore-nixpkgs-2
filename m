From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start VLC on Wayland
Date: Fri, 07 Jul 2023 06:33:31 +0000
Message-ID: <155092.c1624823740@nixpkgs.nixlore.dev>
In-Reply-To: <155092@nixpkgs.nixlore.dev>
References: <155092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155092#issuecomment-1624823740
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I hacked it with:

```nix
environment.systemPackages = with pkgs; [
    ...
    (pkgs.symlinkJoin {
      name = "vlc";
      paths = [ pkgs.vlc ];
      buildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/vlc \
          --unset DISPLAY
      '';
    })
];
```
Special thanks to https://nixos.wiki/wiki/Nix_Cookbook#Wrapping_packages
