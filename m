From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start VLC on Wayland
Date: Thu, 25 Jul 2024 10:47:02 +0000
Message-ID: <155092.c2250032204@nixpkgs.nixlore.dev>
In-Reply-To: <155092@nixpkgs.nixlore.dev>
References: <155092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155092#issuecomment-2250032204
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the updated wrap that also addresses the desktop file
```nix
    # VLC starts on XWayland if DISPLAY is set (which we need to have for legacy apps)
    # Wrap it
    (pkgs.symlinkJoin {
      name = "vlc";
      paths = [ pkgs.vlc ];
      buildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/vlc \
          --unset DISPLAY
        mv $out/share/applications/vlc.desktop{,.orig}
        substitute $out/share/applications/vlc.desktop{.orig,} \
          --replace-fail Exec=${pkgs.vlc}/bin/vlc Exec=$out/bin/vlc
      '';
    })
```
