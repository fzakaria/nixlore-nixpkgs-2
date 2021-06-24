From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: generate TOML config via formats
Date: Thu, 24 Jun 2021 22:23:15 +0000
Message-ID: <126247.rc658321604@nixpkgs.nixlore.dev>
In-Reply-To: <126247.patch.3f0fb7610444@nixpkgs.nixlore.dev>
References: <126247@nixpkgs.nixlore.dev> <126247.patch.3f0fb7610444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126247#discussion_r658321604
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -14,6 +15,15 @@ in
> [...]
> +          (Deprecated) Configuration for Spotifyd. For syntax and directives, see
> +          <link xlink:href="https://github.com/Spotifyd/spotifyd#Configuration"/>.
> +        '';
> +      };
> +
> +      settings = mkOption {
> +        default = {};
> +        type = toml.type;

Perhaps an example value would be nice? I had to guess that the format was

```
services.spotifyd.settings = {
  public = {
    bitrate = 320;
  };
};
```
