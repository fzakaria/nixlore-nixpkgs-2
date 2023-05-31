From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: 0.13.0 -> dev-2023-05
Date: Wed, 31 May 2023 11:03:30 +0000
Message-ID: <202665.c1569980782@nixpkgs.nixlore.dev>
In-Reply-To: <202665@nixpkgs.nixlore.dev>
References: <202665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202665#issuecomment-1569980782
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works great! You may want to post it to discourse, ie. https://discourse.nixos.org/t/prs-ready-for-review/3032, or tag somebody whos more active than the current maintainer.

In the meanwhile, if anybody needs, here's an overlay for the newest version of odin (also fixes missing vendor lib):
```nix
    odin-overlay = self: super: {
      odin = super.odin.overrideAttrs (old: rec {
        version = "dev-2023-05";
        src = super.fetchFromGitHub {
          owner = "odin-lang";
          repo = "Odin";
          rev = "${version}";
          sha256 = "sha256-qEewo2h4dpivJ7D4RxxBZbtrsiMJ7AgqJcucmanbgxY=";
        };

        nativeBuildInputs = with super; [ makeWrapper which ];

        LLVM_CONFIG = "${super.llvmPackages.llvm.dev}/bin/llvm-config";
        postPatch = ''
          sed -i 's/^GIT_SHA=.*$/GIT_SHA=/' build_odin.sh
          sed -i 's/LLVM-C/LLVM/' build_odin.sh
          patchShebangs build_odin.sh
        '';

        installPhase = old.installPhase + "cp -r vendor $out/bin/vendor";
      });
    };
```
