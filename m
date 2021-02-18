From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Thu, 18 Feb 2021 22:24:50 +0000
Message-ID: <107382.rc578787275@nixpkgs.nixlore.dev>
In-Reply-To: <107382.patch.8e59a682a5e9@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev> <107382.patch.8e59a682a5e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#discussion_r578787275
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -202,12 +202,22 @@ in
> [...]
> +          be written into file <filename>99-local.rules</filename>. Thus
> +          they are read and applied after all other rules.
> +        '';
> +      };
> +
> +      extraRules = mkOption {
> +        default = "";
> +        type = types.lines;

We probably should still keep an example here. Maybe

```
ENV{ID_VENDOR_ID}=="046d", ENV{ID_MODEL_ID}=="0825", ENV{PULSE_IGNORE}="1"
```

?
