From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: now uses nixpkgs.hostPlatform
Date: Thu, 13 Oct 2022 14:44:07 +0000
Message-ID: <195681.c1277730227@nixpkgs.nixlore.dev>
In-Reply-To: <195681@nixpkgs.nixlore.dev>
References: <195681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195681#issuecomment-1277730227
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally this is a good change and is needed for containers to work properly in nixos configurations where only hostPlatform is defined but localSystem is set to null (e.g. any modern flake nixos configuration).
_But_ it needs some more changes before we can do that, because currently in non-flake configs localSystem has a default value but hostPlatform does not, so on non-flake configs that were using the localSystem default (which is `builtins.currentSystem`), this will break.
This also means the nixos tests fail, which can be reproduced with `nix build github:maifel-maifel/nixpkgs/mr-containers-hostPlatform#nixosTests.containers-nested`.
