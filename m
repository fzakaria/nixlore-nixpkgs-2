From: "Narsil" <Narsil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Mon, 24 Feb 2025 20:11:36 +0000
Message-ID: <232458.c2679537642@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-2679537642
X-GitHub-Login: Narsil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version works (in the above PR). I fixed nsight_compute in a similar fashion.

For the curious: libQuadDPlugin was fixed by removing all libQt librairies from nsight_compute as original, it's not a slim as it could have, but the missing symbol was `_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@Qt_6` which is a  symbol in libQtWebCore  extremely similar to `_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@@GLIBCXX_3.4.21` which is the real stdlibc++ symbol leading to a lot of confusion for me.
Since it doesn't look like the Qt version from nix is packaging that particular symbol I instead resorted to leaving their custom plugins which are packaged in nsight. This works on later versions  (2024.6.2) because they removed the HARD failure when OpenGL isn't detected as a proper version. I don't think it works on (2023.4.4). I haven't double checked but I remember trying and the app would refuse to launch. 

Big Kudos @danieldk for helping me figure out the symbol version issue.
