From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Thu, 28 Sep 2023 18:45:51 +0000
Message-ID: <257692.rc1340546460@nixpkgs.nixlore.dev>
In-Reply-To: <257692.rc1339258557@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.rc1339258557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1340546460
X-GitHub-Login: de11n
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

I don't know the answer to this. I think it might depend on how common/likely we think it will be for users to configure their own version of `anki`. If there's some reason to believe that will be common, then it makes sense to help users get it right. If we expect folks to rarely, if ever, configure this manually, then it's probably overkill. NixOS tests would be ideal to catch breakages.
