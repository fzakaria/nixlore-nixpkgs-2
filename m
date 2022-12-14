From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 16:04:55 +0000
Message-ID: <192285.rc1048662640@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045149613@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045149613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048662640
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1031 @@
> [...]
> +        Type = "exec";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        UMask = "0077";
> +
> +        RuntimeDirectory = "akkoma";
> +        RuntimeDirectoryMode = "0711";
> +        RuntimeDirectoryPreserve = true;

After giving it some thought, I have come to the conclusion, that the default mode of `0755` may be adequate. Using `0711` prevents listing files in the directory but still allows access to individual files if their name is known and their access mode allows for it. But as all the scripts working in it are very careful about file permissions, there is little gain in excluding read access.

I’ll still explain why the run‐time directory needs to be preserved.
