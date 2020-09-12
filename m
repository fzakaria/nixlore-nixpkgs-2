From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Sat, 12 Sep 2020 10:57:31 +0000
Message-ID: <97702.rc487397555@nixpkgs.nixlore.dev>
In-Reply-To: <97702.patch.2a6679418677@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev> <97702.patch.2a6679418677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#discussion_r487397555
X-GitHub-Login: doronbehar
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

I know many such attribute set options exist in NixOS (e.g [syncthing's declarative folders / devices](https://github.com/NixOS/nixpkgs-channels/blob/61525137fd1002f6f2a5eb0ea27d480713362cd5/nixos/modules/services/networking/syncthing.nix#L119-L125)), but is it really necessary? I remember it was rather confusing to me, to read the example _and_ to see this option together.
