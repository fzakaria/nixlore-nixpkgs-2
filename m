From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flake check mentions cabal2nix in its error message
Date: Thu, 09 Feb 2023 14:12:32 +0000
Message-ID: <181855.c1424253488@nixpkgs.nixlore.dev>
In-Reply-To: <181855@nixpkgs.nixlore.dev>
References: <181855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181855#issuecomment-1424253488
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix flake check` evaluates all attributes of a flake (at least all which are in one of the well known namespaces of nix flakes) to make sure they can evaluate and that they have the right type.

I guess the correct but not quite satisfying solution would be to not check attributes for foreign plattforms (which use ifd).
I am not sure if this is a matter of holding it wrong or nix purposefully making live hard for IFD users.

Another solution would be to configure remote builders for every system. Or like sterni said avoiding ifd.

Yet another simple solution would be to only add attributes for x86_64 to flake in the first place.
