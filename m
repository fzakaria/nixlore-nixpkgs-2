From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.mkDerivation: New `intermediates` output
Date: Sat, 29 Apr 2023 07:19:47 +0000
Message-ID: <227985.rc1181009222@nixpkgs.nixlore.dev>
In-Reply-To: <227985.rc1180216314@nixpkgs.nixlore.dev>
References: <227985@nixpkgs.nixlore.dev> <227985.rc1180216314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227985#discussion_r1181009222
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/incremental/default.nix b/pkgs/test/haskell/incremental/default.nix
> @@ -0,0 +1,35 @@
> +# Demonstration of incremental builds for Haskell. Useful for speeding up CI.

> The nice thing about incremental builds in general is that they degrade gracefully

Yeah, I was thinking about this as well, and this is the same conclusion I came to.  I couldn't think of a good way to test that the intermediates were actually being used (without doing something hacky/brittle), but this does test at least that the intermediate artifacts don't break the build.
