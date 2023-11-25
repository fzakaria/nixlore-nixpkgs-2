From: "tnichols217" <tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Sat, 25 Nov 2023 06:43:48 +0000
Message-ID: <244591.c1826232436@nixpkgs.nixlore.dev>
In-Reply-To: <244591@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#issuecomment-1826232436
X-GitHub-Login: tnichols217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I have checked again and the new packages _are_ in nixos-unstable (my bad) but I believe that your "browser.requireSigning" actually checks the variable set in the package build
https://github.com/NixOS/nixpkgs/blob/19cbff58383a4ae384dea4d1d0c823d72b49d614/pkgs/applications/networking/browsers/firefox/wrapper.nix#L122

I noticed all the other mentions to "browser." in the file do not reference any of the inputs to the build. Additionally, when trying to build my own edition with extensions it still errors out on particularly the "browser.requireSigning" even though it should be true for the devedition. When i merge the pkgs.firefox-devedition-unwrapped with { requireSigning = false; } it will only go on to error out on the sideloading condition, leading me to believe that the requireSigning condition does not actually check the config specified in the build
