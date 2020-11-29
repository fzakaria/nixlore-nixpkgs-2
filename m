From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] copyDesktopItems: add new setup-hook
Date: Sun, 29 Nov 2020 15:29:02 +0000
Message-ID: <105151.c735411490@nixpkgs.nixlore.dev>
In-Reply-To: <105151@nixpkgs.nixlore.dev>
References: <105151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105151#issuecomment-735411490
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is nothing wrong with makeDesktopItem and all packages, besides the ones mentioned above, use it correctly by copying or linking the produced output. It's the usage of the .buildCommand attribute, which is the input of the makeDesktopItem derivation, as a shell input of another derivation (which now lacks the required nativeBuildInputs).

I agree with that. But I don't think the fact that `makeDesktopItem` isn't bad is a reason not share code?

> Question to self: Why are the inputs to derivation(...) available on the output?

Nix choose to implement the `builtins.derivation` primop that way, but I agree it is dubious.
