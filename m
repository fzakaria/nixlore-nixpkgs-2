From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Sat, 12 Sep 2020 19:29:38 +0000
Message-ID: <97702.rc487440823@nixpkgs.nixlore.dev>
In-Reply-To: <97702.rc487397555@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev> <97702.rc487397555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#discussion_r487440823
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -746,6 +746,70 @@ in
> [...]
> +              inherit description;
> +            };
> +          in {
> +            path = mkOption {
> +              type = types.str;
> +              default = name;
> +              description = "The path to the file to create";
> +            };

I tried to disable a tmpfile rule which was an default. With the new option type `<type>.<path>.enable = false` this is more doable.
