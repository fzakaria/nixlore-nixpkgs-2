From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Sat, 15 Jul 2023 16:49:57 +0000
Message-ID: <243298.c1636823745@nixpkgs.nixlore.dev>
In-Reply-To: <243298@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#issuecomment-1636823745
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why the default darwin frameworks are not 11_0 throughout all Nixpkgs

The x86_64-darwin SDK hasn’t been bumped in a while. @toonn is working on a bump to 10.13. As for why, I think there is a desire to use a source-based SDK when possible as well as one to support as many users as possible.

I don’t see needing to support multiple SDKs changing. Some software requires a newer one or should be built with a newer one (e.g., Blender) then back deployed (e.g., MoltenVK). Some could be built with a newer one and work okay, but presumably a lot of software does static feature detection instead of dynamic, so we have to build with as old as possible to maximize support. There are definitely some ergonomic and composability issues with the current approach (SDK-specific `callPackages`). I opened #242666 to discuss the future of SDKs on Darwin.
