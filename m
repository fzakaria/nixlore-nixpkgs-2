From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: add replxx option
Date: Thu, 08 Dec 2022 15:10:25 +0000
Message-ID: <203989.rc1043463282@nixpkgs.nixlore.dev>
In-Reply-To: <203989.patch.efbce7d4aa5e@nixpkgs.nixlore.dev>
References: <203989@nixpkgs.nixlore.dev> <203989.patch.efbce7d4aa5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203989#discussion_r1043463282
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -4,18 +4,27 @@
>  , genBytecode ? false
>  , bqn-path ? null
>  , mbqn-source ? null
> +, enableReplxx ? true

As I have seen before, this was defaulted to false because it can be incompatible with legacy software.

So, it would be useful to create an entry in `all-packages.nix` for a derivation enabling and another disabling it, else ofBorg will merely treat this a dead code.
