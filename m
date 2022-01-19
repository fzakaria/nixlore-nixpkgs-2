From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.furo: 2021.10.9 -> 2022.1.2
Date: Wed, 19 Jan 2022 21:56:58 +0000
Message-ID: <155717.c1016904021@nixpkgs.nixlore.dev>
In-Reply-To: <155717@nixpkgs.nixlore.dev>
References: <155717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155717#issuecomment-1016904021
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update breaks furo. Please don't merge.
The directory $out/lib/python3.10/site-packages/furo/theme/furo/static must not be empty but after this update it is. This happens because in order to build these files, furo now depends on webpack-cli but webpack-cli is broken and I couldn't make it work. See https://github.com/NixOS/nixpkgs/issues/42275#issuecomment-981168616.
To see what breaks in practice when updating furo, try building kitty (not on macOS). kitty's documentation will fail to build.
