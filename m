From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Tue, 13 Jul 2021 19:07:42 +0000
Message-ID: <127245.rc669036933@nixpkgs.nixlore.dev>
In-Reply-To: <127245.patch.145a3d084af9@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev> <127245.patch.145a3d084af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#discussion_r669036933
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/snapraid.nix b/nixos/modules/tasks/snapraid.nix
> @@ -0,0 +1,231 @@
> [...]
> +            ProtectSystem = "strict";
> +            ProtectHome = "read-only";
> +            ReadWritePaths =
> +              # sync requires access to directories containing content files
> +              # to remove them if they are stale
> +              let contentDirs = map dirOf cfg.contentFiles;
> +              in
> +              unique (map (mkPrepend "-") ([ "/var/" ] ++ [ "/media/par" ]

I don't know anything about SnapRAID but are you sure  `/var` and `/media/par` should be here and not in some configuration option that can be overridden?
