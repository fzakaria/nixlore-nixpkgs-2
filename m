From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: easily build flatpaks and/or appimages
Date: Fri, 01 Jan 2021 06:44:07 +0000
Message-ID: <108103.c753271850@nixpkgs.nixlore.dev>
In-Reply-To: <108103@nixpkgs.nixlore.dev>
References: <108103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108103#issuecomment-753271850
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think this is realistic. Binaries built with Nix are full of hard-coded references to `/nix/store` paths for the dynamic loader, libraries, and any other data the package needs. Unlike Docker containers, which have their own filesystem, a Flatpak or AppImage can’t (and/or shouldn’t) just put stuff in `/nix/store`.

Depending on the application, you may be able to link everything statically, and then you don’t need further help from Nix to package it in whatever format you want. Otherwise, you’ll probably need to set up a more traditional build using the upstream Flatpak or AppImage toolchain.
