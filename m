From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig 2.13 without recent patches makes parts of Emacs unusable
Date: Thu, 12 Nov 2020 14:44:03 +0000
Message-ID: <101813.c726121274@nixpkgs.nixlore.dev>
In-Reply-To: <101813@nixpkgs.nixlore.dev>
References: <101813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101813#issuecomment-726121274
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried doing it with `fontconfig` from `master`, but it didn't help. I gave up on `view-hello-file` after 10 minutes. Here is how I have consumed `fontconfig`:

    pkgs-fc = import <nixpkgs> {
      overlays = [];
      config.packageOverrides = super: {
        fontconfig = super.fontconfig.overrideAttrs (oldAttrs: {
            name = "fontconfig-patched";
            src = pkgs.fetchFromGitLab {
              domain = "gitlab.freedesktop.org";
              owner = "fontconfig";
              repo = "fontconfig";
              rev = "b2a54dfb8fe3859cf8c7f1d1d9b43318ef2a0ca3";
              sha256 = "1a39zq24965gpc4myvfcy725wwpx93mwi64ngara6yj21vma58b3";
            };
            patches = []; # All patches are merged already

            # This test uses `curl` to reach external world
            postBuild = ''
              chmod -x test/test-crbug1004254
            '';

            # It's needed now
            buildInputs = oldAttrs.buildInputs ++ [ pkgs.python3 ];
          });
      };
    };
