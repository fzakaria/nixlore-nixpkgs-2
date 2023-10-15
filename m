From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] puredata: upgrade to 0.54-0 and enable darwin
Date: Sun, 15 Oct 2023 14:33:48 +0000
Message-ID: <230569.c1763408453@nixpkgs.nixlore.dev>
In-Reply-To: <230569@nixpkgs.nixlore.dev>
References: <230569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230569#issuecomment-1763408453
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @raboof! I'll look into test running and fixing this when I get to a Linux workstation.
>
> ```
> nix develop --impure --expr '{pkgs ? import <nixpkgs> {}, ...}: pkgs.mkShell { buildInputs = [ (pkgs.puredata-with-plugins [ pkgs.gem ]) ]; }'
> ```
>
> Hoping it's just a matter of adding libndi to buildInputs.

Actually the NDI warning was just that, a warning. It seems something changed with the expected values passed to `-path`, but even with that fixed I'm now getting segmentation faults. Filed #261228 .
