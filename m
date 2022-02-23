From: "TheDelus" <TheDelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-ocl download URL no longer valid
Date: Wed, 23 Feb 2022 13:46:23 +0000
Message-ID: <155664.c1048798400@nixpkgs.nixlore.dev>
In-Reply-To: <155664@nixpkgs.nixlore.dev>
References: <155664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155664#issuecomment-1048798400
X-GitHub-Login: TheDelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Http works for me. Added the following to my overlay to fix the build:
```
  intel-ocl = super.intel-ocl.overrideAttrs (oldAttrs: {
    src = super.fetchzip {
      url = "http://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip";
      sha256 = "0qbp63l74s0i80ysh9ya8x7r79xkddbbz4378nms9i7a0kprg9p2";
      stripRoot = false;
    };
  });
```
