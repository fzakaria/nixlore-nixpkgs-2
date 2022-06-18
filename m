From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: conditionally provision required directories with StateDirectory
Date: Sat, 18 Jun 2022 14:30:26 +0000
Message-ID: <178154.rc900938120@nixpkgs.nixlore.dev>
In-Reply-To: <178154.rc900936108@nixpkgs.nixlore.dev>
References: <178154@nixpkgs.nixlore.dev> <178154.rc900936108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178154#discussion_r900938120
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -854,28 +874,33 @@ in
> [...]
> +          ProtectKernelModules = true;
> +          ProtectKernelTunables = true;
> +          RestrictNamespaces = true;
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +        }
> +        (mkIf (cfg.dataDir == "/var/lib/prosody") {
> +          StateDirectory = "prosody";

I prefer my way as it makes the conditional standout. Too many times it is easy to gloss over a file and miss things like that.

Your opinion, my opinion, either is fine.
