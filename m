From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cloudflared: fix invalid systemd unit, required options with defaults
Date: Wed, 28 Dec 2022 20:43:06 +0000
Message-ID: <206674.rc1058578023@nixpkgs.nixlore.dev>
In-Reply-To: <206674.patch.4c365aa9fc88@nixpkgs.nixlore.dev>
References: <206674@nixpkgs.nixlore.dev> <206674.patch.4c365aa9fc88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206674#discussion_r1058578023
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -217,8 +214,7 @@ in
>                  };
>  
>                  path = mkOption {
> -                  type = with types; nullOr str;
> -                  default = null;

With these changes I'm getting:
```
error: The option `services.cloudflared.tunnels.xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx.ingress."hostname".path' is used but not defined.
```
Why are all these default values being removed?
