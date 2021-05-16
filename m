From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duplicity: enable to prevent backup from growing infinitely
Date: Sun, 16 May 2021 17:56:47 +0000
Message-ID: <120622.rc633119342@nixpkgs.nixlore.dev>
In-Reply-To: <120622.patch.41c7fa448fbc@nixpkgs.nixlore.dev>
References: <120622@nixpkgs.nixlore.dev> <120622.patch.41c7fa448fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120622#discussion_r633119342
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -82,14 +83,61 @@ in {
> [...]
> +      type = types.str;
> +      default = "never";
> +      example = "1M";
> +      description = ''
> +        If <literal>"never"</literal> (the default) always do incremental
> +        backups (the first backup will be a full backup, of course).  If
> +        <literal>"always"</literal> always do full backups (the first backup
> +        will be a full backup, of course).  Otherwise, this must be a string

"the first backup will be a full backup, of course" this doesn't really make sense for the "always" option.
