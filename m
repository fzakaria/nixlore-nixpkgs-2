From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnomeExtensions: add patch framework and fix extensions
Date: Fri, 10 Sep 2021 22:29:42 +0000
Message-ID: <137131.c917250565@nixpkgs.nixlore.dev>
In-Reply-To: <137131@nixpkgs.nixlore.dev>
References: <137131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137131#issuecomment-917250565
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My convention proposal for patches with more than one file:

- Have a folder named something like `patch-$UUID` for every extension
- It contains the necessary files and a `patch.nix`, which is imported from `extensionPatches.nix` (maybe call it `default.nix` instead?).
- The signature of `patch.nix` is a function from derivation attrset to derivation attrset, `old -> new`, so that it can be plugged into `overrideAttrs`. There may be an outer `callPackage` layer for dependencies.
- The convention is enforced by adding some examples that look like this and then cargo cult.
