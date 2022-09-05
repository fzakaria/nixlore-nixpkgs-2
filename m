From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Mon, 05 Sep 2022 14:07:10 +0000
Message-ID: <176025.rc962944336@nixpkgs.nixlore.dev>
In-Reply-To: <176025.patch.9222ff6cb651@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev> <176025.patch.9222ff6cb651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#discussion_r962944336
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -0,0 +1,137 @@
> [...]
> +    settings = mkOption rec {
> +      apply = recursiveUpdate default;
> +      inherit (format) type;
> +
> +      description = ''
> +        This options will be transform in YAML configuration file for the bridge
> +
> +        Look <link xlink:href="https://github.com/tulir/mautrix-whatsapp/wiki/Bridge-setup">here</link> for documentation.

```suggestion
        {file}`config.yaml` configuration as a Nix attribute set.
        Configuration options should match those described in
        [example-config.yaml](https://github.com/mautrix/whatsapp/blob/master/example-config.yaml).
```
Same text as in `mautrix-telegram.nix` and I fixed the URL.
I suggest moving this option to the bottom of the `settings` option.
