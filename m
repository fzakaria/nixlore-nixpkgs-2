From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 11:44:46 +0000
Message-ID: <153211.rc778019502@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc777498194@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc777498194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778019502
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
> @@ -0,0 +1,46 @@
> +let

It is not great, I admit, and as you've noted that's mostly due to `nixos/default.nix` being taken. I've considered turning the existing `nixos/default.nix` into a `__functor`, but I've seen the command line tools behave weird around `__functor` and I don't want to touch such an essential file for an experimental feature.

I've also considered `nixos/eval-config.nix`. While familiarity is good, it is too easily confused with `nixos/lib/eval-config.nix`, which behaves rather differently, both wrt module list and a ton of legacy behavior we don't need.
