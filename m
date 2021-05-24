From: "BurNiinTRee" <BurNiinTRee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 24 May 2021 13:35:19 +0000
Message-ID: <102547.c847047041@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-847047041
X-GitHub-Login: BurNiinTRee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jansol regarding Helvum, I almost got it working. One of the roadblocks though, seems to be #124163.

I got it working by adding `clang` to the `buildInputs`, for example this overlay works for me:
```nix
self: super: {
  helvum = self.rustPlatform.buildRustPackage rec {
    pname = "helvum";
    version = "git";
    src = self.fetchFromGitLab {
      domain = "gitlab.freedesktop.org";
      owner = "ryuukyu";
      repo = "helvum";
      rev = "24fd54affead16f1ed371935fff2c02ae4a50038";
      sha256 = "sha256-LtcPsde/h9rw6OoZfRlIEtzrMIPJDuYJRm/ncgWCgGM=";
    };

    cargoSha256 = "sha256-pCF7iMlu3Ds8NjUfo895fhzFmVXhxnJ/KPQDoFPITi0=";

    nativeBuildInputs = [
      self.pkg-config
      self.clang
    ];
    buildInputs = [
      self.gtk4
      self.glib
      self.pipewire
    ];

    LIBCLANG_PATH = self.llvmPackages.libclang.lib + "/lib/";
  };
}
```
