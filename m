From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling to x86_64-darwin from aarch64-darwin seems broken
Date: Thu, 14 Sep 2023 22:44:34 +0000
Message-ID: <180771.c1720251419@nixpkgs.nixlore.dev>
In-Reply-To: <180771@nixpkgs.nixlore.dev>
References: <180771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-1720251419
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So do you know why making `LibsystemCross` an alias for `Libsystem` works fine on `aarch64-darwin` (which uses `apple-sdk-11.0`) but causes an infinite recursion on `x86_64-darwin` (which gets `Libsystem` from `apple-source-releases`)?

The SDK structure is different between the 10.12 and 11.0 SDKs. The 11.0 SDK mostly just vendors stuff from the SDK while the 10.12 SDK actually builds stuff from the source releases. The stdenv has to jump through a few hoops to build stuff on the source-based SDK that’s a non-issue with the 11.0 SDK.

> Also, is there a better way to debug infinite recursion than `--show-trace`, which doesn't seem to want to show the actual cause of the recursion?

Not really. Debugging infinite recursions sucks. I put off fixing the pkgStatic issue with the clang 16 stdenv for about a month because I didn’t want to deal with it (working on fixing other packages isntead).

Edit: If you’re using the new CLI, you can pass `--debugger` to `nix build`, which lets you inspect things, but you have to be careful not to touch the value that caused the infinite recursion (because it will cause another one).
