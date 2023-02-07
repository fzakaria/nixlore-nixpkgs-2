From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcaddy: 0.3.1 -> 0.3.2, add indeednotjames as maintainer
Date: Tue, 07 Feb 2023 15:21:32 +0000
Message-ID: <215133.rc1098807072@nixpkgs.nixlore.dev>
In-Reply-To: <215133.patch.897bc4daabad@nixpkgs.nixlore.dev>
References: <215133@nixpkgs.nixlore.dev> <215133.patch.897bc4daabad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215133#discussion_r1098807072
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/xcaddy/default.nix b/pkgs/servers/caddy/xcaddy/default.nix
> @@ -2,27 +2,34 @@
> [...]
>    patches = [
> +    ./inject_version_info.diff
>      ./use_tmpdir_on_darwin.diff
>    ];
>  
> +  ldflags = [
> +    "-s"
> +    "-w"

*Technically* this commit does more than fix the build info (strips symbols and DWARF info), but I feel like I'm being too much of a pedant for things we don't have concrete guidelines for, so it's not worth changing -- just figured I'd note it.
