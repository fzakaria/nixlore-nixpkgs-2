From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Thu, 02 Jan 2025 14:14:49 +0000
Message-ID: <242084.rc1900919363@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1900919363
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -252,9 +252,59 @@ in
> [...]
> +         description = lib.mdDoc "Script to run right before the export.";
> +      };
> +
> +      postScript = lib.mkOption {
> +         type = lib.types.lines;
> +         default = "";
> +         description = lib.mdDoc "Script to run after finishing the export.";
> +      };

A thought that occured to me since having the discussion is that this technically isn't necessary as you could just make the exporter service dependent on your own custom service that runs before it.

It probably doesn't hurt to have this though.

These should perhaps also document that they're ran inside the dataDir.
