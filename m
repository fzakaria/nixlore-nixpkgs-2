From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Sat, 05 Sep 2020 12:12:07 +0000
Message-ID: <97152.rc483945299@nixpkgs.nixlore.dev>
In-Reply-To: <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev> <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#discussion_r483945299
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,256 @@
> [...]
> +          };
> +          nfs = {
> +            ports = [ 2049 ];
> +          };
> +          tls = {
> +            ports = [ 443 993 995 5223 8443 8883 9243 ];
> +          };
> +        };

@Infinisil As we discussed on IRC yesterday, apparently this "dictionary-style" (aka attrset of attrsets in Nix) is deprecated by packetbeat and packetbeat wants it to be a list of attrsets. So technically it should be easy to change this attrset of attrsets into a list of attrsets, but as you noted, that will make it immutable once set, so this mean that we somehow have to take the attrset of attrsets and convert it into a list of attrsets, to keep the possibility of the user to actually change this, while still conforming to the wishes of packetbeat.
