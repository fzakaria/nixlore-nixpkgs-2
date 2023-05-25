From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sddm-unstable
Date: Thu, 25 May 2023 10:19:36 +0000
Message-ID: <233965.c1562653655@nixpkgs.nixlore.dev>
In-Reply-To: <233965@nixpkgs.nixlore.dev>
References: <233965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233965#issuecomment-1562653655
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, here is the override I currently use for it to work:

```nix
pkgs.sddm.overrideAttrs (old: rec {
    pname = old.pname + "-unstable";
    version = "2023-05-12";
    src = pkgs.fetchFromGitHub {
      owner = "sddm";
      repo = "sddm"; 
      rev = "58a35178b75aada974088350f9b89db45f5c3800";
      sha256 = "sha256-lTfsMUnYu3E2L25FSrMDkh9gB5X2fC0a5rvpMnPph4k=";
    };

    patches = filter (x: hasSuffix "sddm-ignore-config-mtime.patch" x) old.patches;

    nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.docutils ];

    cmakeFlags = old.cmakeFlags ++ [
      "-DBUILD_MAN_PAGES=ON"   
      "-DSYSTEMD_TMPFILES_DIR=${placeholder "out"}/etc/tmpfiles.d"
      "-DSYSTEMD_SYSUSERS_DIR=${placeholder "out"}/lib/sysusers.d"
    ];

    outputs = (old.outputs or [ "out" ]) ++ [ "man" ];  
  })
  ```
