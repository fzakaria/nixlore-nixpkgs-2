From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Thu, 23 Nov 2023 02:12:32 +0000
Message-ID: <257692.rc1402858649@nixpkgs.nixlore.dev>
In-Reply-To: <257692.rc1339258557@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.rc1339258557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1402858649
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -0,0 +1,153 @@
> [...]
> +        assertion =
> +          (
> +            builtins.compareVersions
> +            (elemAt (builtins.match ".*-(([0-9]+\\.)*[0-9]+)$" cfg.package.name) 0)
> +            "2.1.66"
> +          )
> +          != -1;
> +        message = "anki package <2.1.66 not supported by this module. Earliest supported commit: https://github.com/NixOS/nixpkgs/commit/05727304f8815825565c944d012f20a9a096838a";

We removed this warning, because upstream is now using Anki 23.10.
