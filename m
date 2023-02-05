From: "saviosg" <saviosg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium is unable to load gtk4
Date: Sun, 05 Feb 2023 16:20:11 +0000
Message-ID: <214392.c1418107893@nixpkgs.nixlore.dev>
In-Reply-To: <214392@nixpkgs.nixlore.dev>
References: <214392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214392#issuecomment-1418107893
X-GitHub-Login: saviosg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have written an overlay to work around this issue for the time being, and I'm sharing it here in case anyone else stumbles upon this issue:

 ```
 nixpkgs.overlays = [(self: super: {
      chromium = super.chromium.overrideAttrs (old: {
        buildCommand = let
          libPath = lib.makeLibraryPath [ pkgs.gtk4 ];
        in ''
          ${old.buildCommand}

          ed -v -s "$out/bin/chromium" << EOF
          2i

          export LD_LIBRARY_PATH="\$LD_LIBRARY_PATH\''${LD_LIBRARY_PATH:+:}${libPath}"
          .
          w
          EOF
        '';
      });
    }
  )];
```
