From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/jellyfin: enhanced test
Date: Sat, 01 May 2021 13:24:05 +0000
Message-ID: <120548.rc624509823@nixpkgs.nixlore.dev>
In-Reply-To: <120548.patch.2ab88a31fe10@nixpkgs.nixlore.dev>
References: <120548@nixpkgs.nixlore.dev> <120548.patch.2ab88a31fe10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120548#discussion_r624509823
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
> @@ -1,16 +1,151 @@
> [...]
> +            machine.succeed(
> +                f"${postWith
> +                  "/Library/VirtualFolders?{add_folder_query}"
> +                  payloads.empty}"
> +            )
> +
> +        # Wait for library refresh
> +        time.sleep(1)

Is there an API you can use to detect when it's finished?
