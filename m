From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 26 Jun 2023 15:06:01 +0000
Message-ID: <234615.rc1242347403@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227436606@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227436606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1242347403
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +                    options = {
> +                      keyfiles = lib.mkOption {
> +                        type = with lib.types; listOf (oneOf [ path package ]);
> +                        default = [ ];
> +                        description = lib.mdDoc "A list of dconf keyfiles.";
> +                      };
> +                      settings = lib.mkOption {
> +                        type = lib.types.attrs;

I reconsider this problem. The lockSubpaths feature is totally designed for the nested format. The user should never write a slash format setting and expect a nested subpath lock works for it. I'll add some docs to make it clear. It makes no sense to use different format in the lock and the setting and it's a pain the deal with such edge cases.

> But I am starting to think that maybe we should just use the slash format everywhere and use lib.splitString in the lock generator. I do not really see much of a benefit of the nested format for users and the slash format more closely resembles the keyfile contents so it will hopefully be less confusing.

The slash format is native to dconf keyfiles but the nested format is native to nix. With nested format, it's easier to take advantage of nix features without dealing with key strings. The lockSubpaths is an example.
