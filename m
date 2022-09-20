From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lapce: 0.1.2 -> 0.2.0
Date: Tue, 20 Sep 2022 16:33:50 +0000
Message-ID: <189571.c1252609999@nixpkgs.nixlore.dev>
In-Reply-To: <189571@nixpkgs.nixlore.dev>
References: <189571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189571#issuecomment-1252609999
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to build locally by using a more recent commit than 0.2.0, and it works nicely. Also had to add gtk-schema dirs. Here's the override if anyone wants to try it or refine it into update material.

```nix
  lapce = prev.lapce.overrideAttrs (old: rec {
    pname = "lapce";
    version = "0.2.0";

    src = prev.fetchFromGitHub {
      owner = "lapce";
      repo = "lapce";
      rev = "7867f5050e9d3102121b5746de77805324d3b07f";
      sha256 = "sha256-qm5HDBSMTPS3lLvaNFie+SPAf4fHirn1qAHHQRZ5xIg=";
    };

    cargoDeps = old.cargoDeps.overrideAttrs (_: {
      inherit src;
      name = "${pname}-${version}-vendor.tar.gz";
      outputHash = "sha256-k/CVJ1TGD3/L/m53bxV6J4zckTDfzT0IiUzgyRDI2BE=";
    });
    
    nativeBuildInputs = old.nativeBuildInputs ++ [prev.makeWrapper];
    
    postInstall = ''
      install -Dm0644 $src/extra/images/logo.svg $out/share/icons/hicolor/scalable/apps/lapce.svg
      wrapProgram $out/bin/lapce \
        --prefix XDG_DATA_DIRS : "${prev.gtk3}/share/gsettings-schemas/${prev.gtk3.name}/"
    '';
  });
```
