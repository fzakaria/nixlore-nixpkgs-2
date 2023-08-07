From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023-08-02
Date: Mon, 07 Aug 2023 13:57:51 +0000
Message-ID: <240543.c1667910538@nixpkgs.nixlore.dev>
In-Reply-To: <240543@nixpkgs.nixlore.dev>
References: <240543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240543#issuecomment-1667910538
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No worries. I think that's a good idea, but it wouldn't make the package less brittle in my opinion
> 
> Personally, I think it is brittle because it will most likely require the user to add an overlay. If the user needs a vcpkg port that is unsupported, they need an overlay to replace it with a Nix package If the user needs a vcpkg port that uses some obscure tool, they need an overlay to add it to the list of runtime dependencies

I see. When I say "less brittle" I'm strictly speaking of the point of view of installing and using vcpkg as a user making a non-nix package, or developing a project that needs vcpkg for development. Making symbolic links in a folder and set the vcpkg root there is kinda janky.

This is why I'll also be looking at other similar package manager to see what compiler do they use: the one from their own derivation or the one in the shell they are used in. I want vcpkg to act like any other package managers in nix. I'll probably study them a bit before committing.

> But as far as I know, there is no way to fix that without biting the bullet and writing a full fledged `vcpkg2nix`

+1, absolutely.

I don't think derivations should use vcpkg to build themselves at all. Yes, we would need vcpkg2nix do build dependencies that are not packaged in nixpkgs directly.

I still think having vcpkg usable in a nix shell or installable on a machine a good start though, even if it's not usable by other derivations for now.
