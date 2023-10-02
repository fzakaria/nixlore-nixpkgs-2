From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Mon, 02 Oct 2023 20:57:30 +0000
Message-ID: <258487.rc1343157550@nixpkgs.nixlore.dev>
In-Reply-To: <258487.rc1343152469@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev> <258487.rc1343152469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#discussion_r1343157550
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
> @@ -41,6 +41,11 @@ buildGoModule rec {
>          ${rcloneBin}/bin/rclone genautocomplete $shell rclone.$shell
>          installShellCompletion rclone.$shell
>        done
> +
> +      # filesystem helpers
> +      ln -sf $out/bin/rclone $out/bin/rclonefs
> +      mkdir -p $out/sbin
> +      ln -sf $out/bin/rclone $out/sbin/mount.rclone

It does not but i think I saw other `mount.something` put it in `sbin` so I did the same to keep the convention.
