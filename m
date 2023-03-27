From: "googleson78" <googleson78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs stack uses different hpack than upstream binary release
Date: Mon, 27 Mar 2023 13:59:25 +0000
Message-ID: <223390.c1485155124@nixpkgs.nixlore.dev>
In-Reply-To: <223390@nixpkgs.nixlore.dev>
References: <223390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223390#issuecomment-1485155124
X-GitHub-Login: googleson78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The concrete issue is that 

0. I get stack from `nixpkgs`
1. My colleagues get stack from the official bindist
2. I add new source files
3. I run `stack build`
4. The `.cabal` file gets regenerated to include the newer files, but also potentially other changes happen, because my hpack version is different (at the very least, the hpack version comment changes)
5. I commit the `.cabal` file, as recommended by the issue you linked
6. Now my colleague pulls in my changes, they use an official stack release with a different hpack version, so they get arbitrary issues, depending on the different `hpack` version. At the very least they get some weird mismatch, or the file doesn't get regenerated, etc.

> It seems ridiculous that we'd have to track what stack binaries ship for all eternity.

I don't really understand this - for dev facing tools, isn't it expected that `nixpkgs` would track the official releases? Otherwise this introduces reproducibility issues between getting your tools from `nixpkgs` and from official releases, hence I am now arbitrarily going to get breakage if I choose to use NixOS when collaborating with non-NixOS users (or I have to potentially apply some workarounds to be able to use official releases because official releases don't always work on NixOS).
