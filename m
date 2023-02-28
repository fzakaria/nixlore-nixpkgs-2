From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixup editorconfig action with Nix 2.14.0
Date: Tue, 28 Feb 2023 19:42:31 +0000
Message-ID: <218858.c1448758169@nixpkgs.nixlore.dev>
In-Reply-To: <218858@nixpkgs.nixlore.dev>
References: <218858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218858#issuecomment-1448758169
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity: the issue is that, with Nix 2.14.0, some shenanigans happened with the install script and `~/.nix-profile/bin` disappeared from `$PATH`. We can "get around this" by using `nix-shell` (which is arguably the proper solution regardless of this issue, as @figsoda pointed out in the dev room on Matrix), and we can continue chasing the bug down upstream in Nix.

Possible candidates that caused this are:

https://github.com/NixOS/nix/pull/5588 (most likely, IMVHO, but no evidence yet)
https://github.com/NixOS/nix/pull/5226
