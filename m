From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mullvad-vpn: add mullvad-exclude wrapper & systemPackage
Date: Thu, 30 Jun 2022 14:34:19 +0000
Message-ID: <179695.rc911104256@nixpkgs.nixlore.dev>
In-Reply-To: <179695.patch.0f476b08ab4d@nixpkgs.nixlore.dev>
References: <179695@nixpkgs.nixlore.dev> <179695.patch.0f476b08ab4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179695#discussion_r911104256
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
> @@ -4,24 +4,45 @@ let
> [...]
> +      default = false;
> +      description = ''
> +        This option enables Mullvad VPN daemon.
> +        This sets <option>networking.firewall.checkReversePath</option> to "loose", which might be undesirable for security.
> +      '';
> +    };
> +
> +    excludeWrapper = mkOption {

I'd suggest something like:

```suggestion
    enableExcludeWrapper = mkOption {
```

Otherwise, it may be misinterpreted to mean "exclude the wrapper" rather than "include the `mullvad-exclude` wrapper" to people quickly skimming configs / the module.
