From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Fri, 21 Oct 2022 22:32:11 +0000
Message-ID: <194578.c1287497808@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1287497808
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert in this but it seems `mkDerivation` as a direct parameter is a remnant of an older style of packaging QT apps. Just use `stdenv.mkDerivation` and add `wrapQtAppsHook` to `nativeBuildInputs` for both versions.

As for version selection, I'd use a pattern similar to Emacs. A generic.nix with a function that takes version and hash and returns the existing package function. Then add versioned files that simply call generic.nix with a certain version. (You could do the same in a single file, that's preference.)

In the derivation we can then check against the version for optional dependencies etc. using `finalAttrs.version` (or rec but it kinda sucks).
