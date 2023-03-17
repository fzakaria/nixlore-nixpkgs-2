From: "thled" <thled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leftwm: fix to also patchelf lefthk-worker
Date: Fri, 17 Mar 2023 16:06:42 +0000
Message-ID: <197018.c1474066082@nixpkgs.nixlore.dev>
In-Reply-To: <197018@nixpkgs.nixlore.dev>
References: <197018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197018#issuecomment-1474066082
X-GitHub-Login: thled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This problem is still existed. Why this PR has not merge? Maybe someone could provide the codes using `overlays` to fix the issue temporary?

I use the following overlay:

```nix
nixpkgs.overlays = [
    (self: super: {
      leftwm = super.leftwm.overrideAttrs (oldAttrs: rec {
        version = "0.4.0";

        src = super.fetchFromGitHub {
          owner = "leftwm";
          repo = "leftwm";
          rev = "360834f42734125758905059f2aedb6316d176ac";
          sha256 = "sha256-mjFRGMQNTTw9G2X81EjamLL3dwMGU56t95Ao4uCAUoc=";
        };

        cargoDeps = oldAttrs.cargoDeps.overrideAttrs (lib.const {
          name = "leftwm-0.4.0-vendor.tar.gz";
          inherit src;
          outputHash = "sha256-XJdnjfeLMwdgfwegkzJY/ksWLylKS8pse2/Xs7XTtrU=";
        });

        postInstall = ''
          for p in $out/bin/left*; do
            patchelf --set-rpath "${super.lib.makeLibraryPath [super.pkgs.xorg.libXinerama super.pkgs.xorg.libX11]}" $p
          done
        '';
      });
    })
  ];
```
