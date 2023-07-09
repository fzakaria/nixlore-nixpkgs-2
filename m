From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sun, 09 Jul 2023 15:43:06 +0000
Message-ID: <242084.rc1257503787@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1257503787
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -199,9 +207,41 @@ in
> [...]
> +
> +      options = mkOption {
> +         type = types.str;
> +         default = "-c -d";
> +         description = lib.mdDoc "Options to pass to the document exporter.";
> +      };
> +
> +      postScript = mkOption {

A preScript could also be useful. It should run after vars like destination and soruce are set but before the exporter runs.

I hardlink the media to the export dir first such that the export takes no additional space for example.

See https://github.com/Atemu/nixos-config/blob/acb974f94de9ab3a16928a9bb01051a1cf1ec2f6/paperless.nix#L49-L70
