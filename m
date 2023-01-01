From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation.installPhase fails without a Makefile
Date: Sun, 01 Jan 2023 23:01:23 +0000
Message-ID: <208625.c1368557290@nixpkgs.nixlore.dev>
In-Reply-To: <208625@nixpkgs.nixlore.dev>
References: <208625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208625#issuecomment-1368557290
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would that work? I'm new to nix and still learning. derivation still needs to put something into $out in order to work

Yes, but a derivation which does `cp $src $out` is, except for the unpack and fixup phases, the same as just replacing the `pkgs.stdenv.mkDerivation {}` with `./.`, as `./.` expands to a store path with the contents of that path copied into it.

> As in no build phase? Or would you consider a bunch of bash, python, and perl scripts with dependencies (buildInputs) that have to be copied into $out/bin/ also "not doing anything"?

Then you would have to specify a custom `installPhase` to copy the scripts to `$out/bin/`. Your previous suggested default of `cp $src $out` isn't correct here.

Which underscores the problem, that there's no general way to know what the "build output" actually is. And given that it's the purpose of a derivation, it's better to fail if the convenience here doesn't work so the user can do it properly instead of just copying some arbitrary files. In your example derivation, for instance, you'd end up with a spurious `default.nix` in the output if it worked how you wanted.
