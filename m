From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-*: pass in overridden libpcap in all-packages.nix
Date: Sat, 02 Jan 2021 19:45:59 +0000
Message-ID: <96950.r560652232@nixpkgs.nixlore.dev>
In-Reply-To: <96950@nixpkgs.nixlore.dev>
References: <96950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96950#pullrequestreview-560652232
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As written in https://github.com/NixOS/nixpkgs/issues/91011, bluez seems a bit flaky in general. We shouldn't try to patch this around in other things consuming bluez, but fix it properly.

Please move the `libpcap` override to `all-packages.nix` (as you did), but keep with `withBluez = stdenv.isLinux;` as is.

You can then easily override `wireshark-cli` in your server overlay.

People might want to still have `wireshark-cli` with bluez support.
