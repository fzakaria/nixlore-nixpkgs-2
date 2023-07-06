From: "jameswood" <jameswood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_lightburn_1.2.01_=E2=86=92_1.4.00?=
Date: Thu, 06 Jul 2023 03:39:25 +0000
Message-ID: <229515.c1622919532@nixpkgs.nixlore.dev>
In-Reply-To: <229515@nixpkgs.nixlore.dev>
References: <229515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229515#issuecomment-1622919532
X-GitHub-Login: jameswood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies if this is the wrong place for this &mdash; I've been trying to get LightBurn 1.4.00 to install and run on NixOS.

I'm working from within a clone of nixpkgs. I've duplicated the existing `lightburn/default.nix` to make a `lightburn-1_4_00/default.nix`. I've also moved the existing .nix to 'lightburn-1_2_01/default.nix` and added `lightburn = lightburn-1_4_00;` to `all-packages.nix` because all that seemed sensible if I'm going to get it working and PR the fix (?).

I've found that if I comment out the existing `rm -rf LightBurn/lib LightBurn/plugins` to leave the vendor-supplied libraries and plugins in place, 1.4.00 will build and run. Could it be that `wrapQtApp` is missing some required libraries, or possibly wrapping some incorrect versions? My understanding is that leaving those libraries/plugins in place is not the NixOS way &mdash; is that correct?

I've also added `cups` to the dependencies and the `buildInputs` because PatchElf was complaining.

First-time NixOS user, loving it so far. Interesting challenge! Very open to any advice or tips (@q3k?). I'll keep plodding along!
