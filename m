From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Wed, 12 Jan 2022 18:47:27 +0000
Message-ID: <148479.c1011348460@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-1011348460
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tholzschuh, thanks for letting me know you have pro. Unfortunately I feel a little out of my depth making any attempt to package it if I don't have a copy of it myself but if you want to use Pro with Nix then there are probably others.

I've given a little more thought to how it should be done and it sounds like what happens when you download Pro after installing it is that you get some files (maybe in a zip archive or tarball?) that come with instructions on where to put the Pro executable, where to put your Rack directory, where to copy the VST, etc. Probably the best way to accommodate this, instead of adding Pro to nixpkgs, would be to maintain a simple Nix expression in a file that you would copy to your local directory alongside the file you downloaded from the VCV Rack web site, and then you'd use a Nix command like some variation of `nix-env -f ./ -iA vcv-rack-pro` to imperatively install Pro to your user profile. This wouldn't be declarative like nixpkgs but it would side-step the problems of needing to be authenticated with VCV Rack in order to download the Pro binary, and of unstable checksums that would result from grabbing possibly unversioned archive files. The Nix expression would take care of unpacking the archive, patching the binary, and putting all the files where they're supposed to go.

Hopefully some Nix packager who has a licence for Pro will have a go at this; if they do they could probably maintain it in their own repo since with the solution I'm suggesting it wouldn't belong in nixpkgs.
