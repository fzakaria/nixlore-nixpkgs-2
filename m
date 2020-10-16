From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: init sass clubhouse-cli makam inliner undollar (combine several PRs)
Date: Fri, 16 Oct 2020 09:00:20 +0000
Message-ID: <100606.c709921631@nixpkgs.nixlore.dev>
In-Reply-To: <100606@nixpkgs.nixlore.dev>
References: <100606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100606#issuecomment-709921631
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a change to the `makam` package. I simply wrapped the `patchelf` call in a condition so it only runs when we're on linux. The reason for this is that `otool -L ./result/lib/node_modules/makam/makam-bin-darwin64` only turns up `libSystem`. I know more or less nothing about how dynamic linking works on MacOS but I guess the `patchelf` call here is really only necessary on Linux.

I can run `makam` so it outputs help text. So from my side this is now good to merge @ryantm 

Also **I didn't re-run `generate.sh` after adding the `if`** because that would only update NodeJS dependencies and the change to the `patchelf` call shouldn't affect that, right?
