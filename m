From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Update Darwin bootstrap files
Date: Tue, 28 Mar 2023 12:54:47 +0000
Message-ID: <222717.c1486835970@nixpkgs.nixlore.dev>
In-Reply-To: <222717@nixpkgs.nixlore.dev>
References: <222717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222717#issuecomment-1486835970
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe almost all the packages in #180931 now build on x86_64-darwin, or at least at some point.

In the meantime, it is currently difficult to build GTK-dependent packages with `darwin.apple_sdk_11_0.callPackage` without hacks, simply because of the `propagatedBuildInputs` here:

https://github.com/NixOS/nixpkgs/blob/656670527ad638f22a7ff3ff24da7bc1fc55e422/pkgs/development/libraries/gtk/3.x.nix#L151-L152

And I think bumping everything to 11.0 is the most direct way to solve this...
