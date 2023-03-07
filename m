From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: 3.3.8 -> 3.7.3
Date: Tue, 07 Mar 2023 10:08:44 +0000
Message-ID: <215754.c1457895824@nixpkgs.nixlore.dev>
In-Reply-To: <215754@nixpkgs.nixlore.dev>
References: <215754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215754#issuecomment-1457895824
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AtaraxiaSjel: I noticed that the fix mentioned in https://github.com/flutter/flutter/issues/116703#issuecomment-1403956612 basically just copies to `bin/cache/artifacts`.

Please note that we are actively removing that: 
https://github.com/AtaraxiaSjel/nixpkgs/blob/81767d7fa41e8b0400d3c675b9bb4667ceddc1ad/pkgs/development/compilers/flutter/flutter.nix#L72

The upstream issue is also that the **git repo is missing the files**, not that the *release tarballs* are missing the files.
I was confused earlier, because we build from the tarballs.

So, woudln't just
- not deleting artifacts
- copying the x64 shader artifacts to arm64 (as the fix above does)
fix the issue?
