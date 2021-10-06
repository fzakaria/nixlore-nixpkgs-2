From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Wed, 06 Oct 2021 19:21:49 +0000
Message-ID: <140792.rc723608630@nixpkgs.nixlore.dev>
In-Reply-To: <140792.patch.9d8ec97bb7f7@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.patch.9d8ec97bb7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r723608630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -163,7 +175,14 @@ let format' = format; in let
>    users   = map (x: x.user  or "''") contents;
>    groups  = map (x: x.group or "''") contents;
>  
> -  closureInfo = pkgs.closureInfo { rootPaths = [ config.system.build.toplevel channelSources ]; };
> +  basePaths = [ config.system.build.toplevel ]
> +              ++ lib.optional copyChannel channelSources;

```suggestion
    ++ lib.optional copyChannel channelSources;
```
