From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/invidious: add automaticRestart option
Date: Thu, 08 Jun 2023 08:42:17 +0000
Message-ID: <236025.rc1222659194@nixpkgs.nixlore.dev>
In-Reply-To: <236025.rc1222063352@nixpkgs.nixlore.dev>
References: <236025@nixpkgs.nixlore.dev> <236025.rc1222063352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236025#discussion_r1222659194
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -155,6 +159,27 @@ in
>        description = lib.mdDoc "The Invidious package to use.";
>      };
>  
> +    automaticRestart = {

If we directly set `RuntimeMaxSec` and `Restart`, `mkDefault` could be used so that users can override them without using `mkForce`.
