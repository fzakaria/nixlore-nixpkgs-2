From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: add automatic nilfs2 detection
Date: Sun, 09 Oct 2022 13:47:15 +0000
Message-ID: <193773.rc990791238@nixpkgs.nixlore.dev>
In-Reply-To: <193773.patch.23d5c9038e6c@nixpkgs.nixlore.dev>
References: <193773@nixpkgs.nixlore.dev> <193773.patch.23d5c9038e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193773#discussion_r990791238
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/nilfs2.nix b/nixos/modules/tasks/filesystems/nilfs2.nix
> @@ -0,0 +1,63 @@
> [...]
> +    };
> +
> +  };
> +
> +  options = {
> +    boot.nilfs2 = {
> +      cleanerd_conf = mkOption {
> +        type = types.attrsOf types.lines;

Would `(pkgs.formats.keyValue { }).format` work here?
