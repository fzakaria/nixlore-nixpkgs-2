From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: Add transformation matrix option
Date: Sat, 11 Sep 2021 15:39:28 +0000
Message-ID: <137336.rc706627394@nixpkgs.nixlore.dev>
In-Reply-To: <137336.patch.4598ff3bb844@nixpkgs.nixlore.dev>
References: <137336@nixpkgs.nixlore.dev> <137336.patch.4598ff3bb844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137336#discussion_r706627394
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -163,6 +163,15 @@ let cfg = config.services.xserver.libinput;
>            '';
>        };
>  
> +      transformationMatrix = mkOption {
> +        type = types.nullOr types.str;

maybe this can be
```nix
with types; nullOr (addCheck (listOf float) (x: builtins.length x == 9))
```
