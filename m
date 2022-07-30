From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Sat, 30 Jul 2022 05:51:01 +0000
Message-ID: <167388.rc933757558@nixpkgs.nixlore.dev>
In-Reply-To: <167388.rc933727593@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.rc933727593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933757558
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -334,6 +334,78 @@ rec {
>  ${expr "" v}
>  </plist>'';
> 
> +  toLibconfig = { }:

I don't mean to imply what you've done isn't helpful. To be clear the example that I previously suggested will not work (`"cid": "0x56"`).

Regarding nix: this comment is too brief on my part. I'm doing parsing work with regex trying to apply types to strings. It works but likely could be better with different tools :shrug:. I also should not have implied I wanted you in particular to come up with an alternative.

Regarding surprise: I tried the least surprising thing to me :D. I produced an example using strings for hexadecimal values. Likely assuming `"..."` would be passed through without quotes as I wasn't aware of the types used by libconfig. Similarly I'm surprised `()` and `[]` are interchangeable in `keys:`. Poking at the spec I can guess why it would work.

Most of what I've attempted to address, and poorly communicated, is treating `lib.toLibconfig` as a workable tool for others. Your work around for the integer type is probably all that's needed for `logiops` and can be addressed in the `example`, `description`, and perhaps a comment on the generator.
