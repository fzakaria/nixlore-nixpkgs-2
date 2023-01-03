From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash: Getting quotes is broken in 22.05
Date: Tue, 03 Jan 2023 17:08:05 +0000
Message-ID: <176230.c1370015640@nixpkgs.nixlore.dev>
In-Reply-To: <176230@nixpkgs.nixlore.dev>
References: <176230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176230#issuecomment-1370015640
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around this on my nixos config by adding a patch ([here](https://github.com/nevivurn/nixos-config/commit/1d33b46f0c38ecbd67b148bb3421193871ce3a85#diff-d3855ffb562862e26c810a512040b238ca8dadfe3120feaab50d8ba2bdee66c2)) to execute the helpers directly without calling out to perl. It seems to work for me.

Will this break anything? If desired, I can submit a PR with this patch.

Also, the perl helpers seem to be getting wrapped explicitly ([here](https://github.com/NixOS/nixpkgs/blob/83481b87082efe630b6bcd3c5089f488d90be51f/pkgs/applications/office/gnucash/default.nix#L177-L180)) is this not the reason the perl helpers are getting wrapped with binary executables?
