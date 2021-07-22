From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: generate TOML config via formats
Date: Thu, 22 Jul 2021 17:48:02 +0000
Message-ID: <126247.rc675033366@nixpkgs.nixlore.dev>
In-Reply-To: <126247.patch.3f0fb7610444@nixpkgs.nixlore.dev>
References: <126247@nixpkgs.nixlore.dev> <126247.patch.3f0fb7610444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126247#discussion_r675033366
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -14,6 +18,16 @@ in
> [...]
> +          <link xlink:href="https://github.com/Spotifyd/spotifyd#Configuration"/>.
> +        '';
> +      };
> +
> +      settings = mkOption {
> +        default = {};
> +        type = toml.type;
> +        example = { public.bitrate = 320; };

My bad, `public` should be `global`.

```suggestion
        example = { global.bitrate = 320; };
```
