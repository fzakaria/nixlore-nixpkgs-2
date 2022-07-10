From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Sun, 10 Jul 2022 13:59:06 +0000
Message-ID: <180931.rc917400505@nixpkgs.nixlore.dev>
In-Reply-To: <180931.rc917398805@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev> <180931.rc917398805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#discussion_r917400505
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/moltenvk/default.nix b/pkgs/os-specific/darwin/moltenvk/default.nix
> @@ -1,42 +1,34 @@
> [...]
> -  buildInputs = [
> -    AppKit
> -    Foundation
> -    Metal
> -    QuartzCore
> -  ];
> +  buildInputs = [ AppKit Foundation Metal QuartzCore cereal ]
> +    ++ builtins.attrValues finalAttrs.passthru;

Thanks. I integrated both this and the other suggestion into the commit and folded the Co-authored-by annotation into the commit .
