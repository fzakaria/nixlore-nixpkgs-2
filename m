From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duplicity: enable to prevent backup from growing infinitely
Date: Sun, 16 May 2021 17:58:34 +0000
Message-ID: <120622.rc633119508@nixpkgs.nixlore.dev>
In-Reply-To: <120622.patch.41c7fa448fbc@nixpkgs.nixlore.dev>
References: <120622@nixpkgs.nixlore.dev> <120622.patch.41c7fa448fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120622#discussion_r633119508
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -82,14 +83,61 @@ in {
> [...]
> +        description = ''
> +          If non-null, delete all backups sets that are older than the count:th last full
> +          backup (in other words, keep the last count full backups and
> +          associated incremental sets).
> +        '';
> +      };
> +      maxIncr = mkOption {
> +        type= types.nullOr types.int;

It seems that this is not formatted. I don't care, but since this PR contains a "format" commit, maybe reformat the files?
