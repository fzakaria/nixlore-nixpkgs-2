From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Thu, 02 Jan 2025 14:10:51 +0000
Message-ID: <242084.rc1900915594@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1900915594
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -252,9 +252,59 @@ in
> [...]
> +
> +      options = lib.mkOption {
> +         type = lib.types.attrs;
> +         default = {
> +          "no-progress-bar" = true;
> +          "--no-color" = true;
> +          "--compare-checksums" = true;
> +          "--delete" = true;

I don't think this works with dashes in the names.

This would also get overridden whole when anything is customised which is a bit annoying. The complexity of solving that (i.e. submodule) might not be worth it though.
