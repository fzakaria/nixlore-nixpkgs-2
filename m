From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cloudflared: fix invalid systemd unit, required options with defaults
Date: Fri, 30 Dec 2022 10:53:37 +0000
Message-ID: <206674.rc1059339243@nixpkgs.nixlore.dev>
In-Reply-To: <206674.rc1058578023@nixpkgs.nixlore.dev>
References: <206674@nixpkgs.nixlore.dev> <206674.rc1058578023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206674#discussion_r1059339243
X-GitHub-Login: jyooru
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

Oops, I didn't realise this was for the submodule - in my configuration I'm just using `attrsOf str`. I've reverted this.
