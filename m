From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 08 Jan 2021 05:26:19 +0000
Message-ID: <108562.c756554745@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-756554745
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To simplify the `postBuild` in `wrapper.nix`, I want to define a `wrap.sh` as well, which would be brought into scope with a `wrap-octave.nix` file. I was looking through both Python's and Lua's examples, and couldn't figure out how to make it work. I know there needs to be a call to `makeSetupHook`, but when I was working with that, bash functions would only accept a single argument, and completely ignore a second one. My first pass at this is [here](https://github.com/KarlJoad/nixpkgs/blob/octave/shell-script-helper/pkgs/development/interpreters/octave/wrap-octave.nix) and [the shell script](https://github.com/KarlJoad/nixpkgs/blob/octave/shell-script-helper/pkgs/development/interpreters/octave/wrap.sh)

If I can properly define a `wrap.sh` file, then that simplifies the building of the path to `octave_packages`, and will allow me to more easily add packages as run-time dependencies (using `propagatedBuildInputs`). Doing this would allow me to remove the `overrideAttrs` that is currently going on in `symbolic/default.nix`.
See [here](https://github.com/NixOS/nixpkgs/blob/ba410c2647f71089c23fddf86b5c9a47628e0b3a/pkgs/development/interpreters/python/wrap.sh#L105) to see what Python does in `wrap.sh`.
