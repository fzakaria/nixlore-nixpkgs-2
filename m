From: "python-mario-bot" <python-mario-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mario: init at version 0.0.155
Date: Wed, 08 Jul 2020 19:56:21 +0000
Message-ID: <90695.c655724059@nixpkgs.nixlore.dev>
In-Reply-To: <90695@nixpkgs.nixlore.dev>
References: <90695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90695#issuecomment-655724059
X-GitHub-Login: python-mario-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the reluctance to have so many new dependency derivations. Smaller packages hog less resources, and re-using the existing nixpkgs would mean eliminating the need to rebuild and store versions that have already been built with `buildPythonPackage`.

On the other hand, building from Poetry lockfiles makes it easier to create and maintain derivations, since most of the work is automated. Additionally, as poetry2nix usage becomes more common in the wild, poetry2nix nixpkgs will increasingly be able to reuse cached builds. This will have a compounding effect, where each additional poetry2nix package in nixpkgs makes it easier to use poetry2nix (and thus easier to use Nix). 

Perhaps `mario` can be part of the experiment in seeing how well poetry2nix integrates into nixpkgs.
