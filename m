From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Thu, 24 Feb 2022 17:43:58 +0000
Message-ID: <161221.c1050102206@nixpkgs.nixlore.dev>
In-Reply-To: <161221@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#issuecomment-1050102206
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that there is actually an [existing package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/unigine-valley/default.nix) for the valley benchmark. That one looks to result in an even more thorough and cleans up the resulting install directory a fair bit.

If you feel like still improving on this you could change this package to work the same way as unigine-valley, move the unigine_heaven entry in all-packages.nix next to the unigine-valley one and rename it to unigine-heaven instead of unigine_heaven so that both benchmarks follow the same naming scheme.

I'd still keep the libGL -> libglvnd change though, and the `sh $src --target $out` instead of the extra copy for extracting the .run file. These two changes should probably also be made to the unigine-valley package (either in this PR or separately) since libglvnd is the more correct solution nowadays and using less disk space at build time is always nice.
