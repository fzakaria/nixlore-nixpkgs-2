From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_testing_bcachefs: enable quota, POSIX ACL and useful debugging for tx
Date: Fri, 14 Jul 2023 22:11:06 +0000
Message-ID: <243516.rc1264210770@nixpkgs.nixlore.dev>
In-Reply-To: <243516.patch.9895d0b0c50d@nixpkgs.nixlore.dev>
References: <243516@nixpkgs.nixlore.dev> <243516.patch.9895d0b0c50d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243516#discussion_r1264210770
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -32,6 +32,13 @@
>          sha256 = diffHash;
>        };
>  
> -      extraConfig = "BCACHEFS_FS m";
> +      extraConfig = ''

Tangential, but should we move this to structuredExtraConfig? That way things like the comments here won't cause rebuilds when changed.
