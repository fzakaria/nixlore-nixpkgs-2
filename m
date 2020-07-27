From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Teleport SSH/PKI Cluster Module: Init
Date: Mon, 27 Jul 2020 21:14:03 +0000
Message-ID: <93836.rc461173801@nixpkgs.nixlore.dev>
In-Reply-To: <93836.rc460574314@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev> <93836.rc460574314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836#discussion_r461173801
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,76 @@
> [...]
> +      dataDir = mkOption {
> +        type = types.path;
> +        default = "/var/lib/teleport/";
> +        description = ''
> +          Directory to store Teleport Service data.
> +        '';
> +      };
> +      configText = mkOption {

I was mentioning the note you made above:
```
  # This becomes the main config file
  # To be used in the future when I add seperate option sections for each part of teleport
  # Rather then writing a single yaml file directly into your nix file.
```

Since the file format is `yaml` this maps nicely to a `nix` attribute set. Very shortly `nix` will have even nicer support for this, see https://github.com/NixOS/nixpkgs/pull/75584 if interested.
