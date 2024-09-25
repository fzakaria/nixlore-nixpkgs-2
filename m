From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails when targeting aarch64 from x86 machines
Date: Wed, 25 Sep 2024 14:23:35 +0000
Message-ID: <177873.c2374241090@nixpkgs.nixlore.dev>
In-Reply-To: <177873@nixpkgs.nixlore.dev>
References: <177873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177873#issuecomment-2374241090
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> Another workaround could be adding the aarch64 host as a remote builder on the source host.

This will produce a `nixos-rebuild` script whose shebang points to an aarch64 bash, which can't run natively on the (e.g. `x86_64-linux`) source host. Not at all if it's a macOS source host.

-----

Potential solutions:
- Put a function in `system.build` that returns an executable `nixos-rebuild` for any given system. Pass the value of `nix eval --expr --impure builtins.currentSystem` to the function.
- Behaves as `--fast` by default and not reexec `nixos-rebuild`. I think it's an acceptable default behavior. `nixos-rebuild` could check that it supports all the features a NixOS configuration declares that it needs (new compatibility management feature).
   - This PR moves more responsibilities to the target host: https://github.com/NixOS/nixpkgs/pull/344407
