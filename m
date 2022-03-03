From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Thu, 03 Mar 2022 23:27:57 +0000
Message-ID: <148550.c1058658524@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-1058658524
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora I've been using the following expression:

```
blender = pkgs.blender.overrideAttrs (orig: rec {
    version = "3.0.0";
    src = pkgs.fetchurl {
      url = "https://download.blender.org/source/${orig.pname}-${version}.tar.xz";
      sha256 = "1jzirg60c2lhln78a7phbsk2ssvcdqxqb3awp895m0pqrlmz7w2h";
    };
    buildInputs = orig.buildInputs ++ (with pkgs; [ zstd ]);
  });
```
