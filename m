From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Sun, 10 Sep 2023 20:07:11 +0000
Message-ID: <225601.rc1320853784@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc1320741506@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc1320741506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r1320853784
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -1,695 +1,434 @@
>  { config, lib, pkgs, ... }:
>  
>  with lib;

Oh those nice out-of-context clippings.

1. The Nix language is not the C preprocessor language, and `with lib` is not equivalent to `#include  <cstdlib>`.

     Nix does not merely copy-pastes code , it effectively parses the whole `lib`, even if lazily.

1. What is holding you to write `with types;` too? This is just "2 or 3 ocurrences"...

1. Can you tell me precisely which functions you are really using from `lib` in this 434-line file (with a spurious blank line at the end)?

1. Are you sure that those `lib.mdDoc` you substituted by `mdDoc` are really equivalent to `mdDoc`, and not `lib.lib.mdDoc`?
Justify your answer ("ofborg didn't complain" or any other variation of "it worked in my machine" are not answers).
