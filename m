From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/macos-builder: review comments from #206951
Date: Sat, 24 Dec 2022 02:16:44 +0000
Message-ID: <207486.rc1056715243@nixpkgs.nixlore.dev>
In-Reply-To: <207486.patch.6ed75a168dd1@nixpkgs.nixlore.dev>
References: <207486@nixpkgs.nixlore.dev> <207486.patch.6ed75a168dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207486#discussion_r1056715243
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -93,7 +96,7 @@ in
>          };
>        });
>  
> -  system.stateVersion = "22.05";
> +  inherit (config.system) stateVersion;

There are two issues here:

- This sets `stateVersion` and not `system.stateVersion`
- If it were changed to set `system.stateVersion` then this also seems like it would also trigger infinite recursion.
