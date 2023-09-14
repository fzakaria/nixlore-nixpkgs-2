From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling to x86_64-darwin from aarch64-darwin seems broken
Date: Thu, 14 Sep 2023 06:35:42 +0000
Message-ID: <180771.c1718845094@nixpkgs.nixlore.dev>
In-Reply-To: <180771@nixpkgs.nixlore.dev>
References: <180771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-1718845094
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out the source of the loop. The `apple-source-releases` version of `Libsystem` depends on `stdenv.cc` https://github.com/NixOS/nixpkgs/blob/ac08ee94ac593bda4dcc276f1f99c59bdba49362/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix#L171
which (I believe?) in turn depends on `Libsystem`, while the `apple-sdk-11.0` version of `Libsystem` uses `stdenvNoCC`:
https://github.com/NixOS/nixpkgs/blob/ac08ee94ac593bda4dcc276f1f99c59bdba49362/pkgs/os-specific/darwin/apple-sdk-11.0/libSystem.nix#L3
which prevents this recursion. I haven't figured out why `cc` depends strictly on it though, instead of just being lazily recursive, only in attributes, which would be fine, since we only need some attributes, not the full derivation.

-----

**Edit:** Hmm, commenting out those dependencies on `cc` in `Libsystem/default.nix` gives me a bunch of errors elsewhere that `stdenv.cc == null`, so clearly something is very wrong. Maybe I should just leave this to someone who knows what they're doing.
