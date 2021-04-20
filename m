From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to execute: 'mcomix'
Date: Tue, 20 Apr 2021 19:10:03 +0000
Message-ID: <119936.c823532364@nixpkgs.nixlore.dev>
In-Reply-To: <119936@nixpkgs.nixlore.dev>
References: <119936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119936#issuecomment-823532364
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolute paths in desktop file break menu editing functionality in DE, and are undesirable. https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-532710033

I suspect that current behavior is as expected.

Solution: 
`nix-shell -I nixpkgs=. -p dex mcomix3 --run "dex $(nix-build  -A mcomix3)/share/applications/mcomix.desktop"`
... and it appears the real problem is that the executable is called `mcomix3` not `mcomix`.
