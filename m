From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pppd: add systemd support and waitUntilReady option
Date: Sun, 16 Jul 2023 12:21:07 +0000
Message-ID: <242726.rc1264673825@nixpkgs.nixlore.dev>
In-Reply-To: <242726.rc1261057667@nixpkgs.nixlore.dev>
References: <242726@nixpkgs.nixlore.dev> <242726.rc1261057667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242726#discussion_r1264673825
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
> @@ -65,7 +76,10 @@ in
>  
>      mkEtc = peerCfg: {
>        name = "ppp/peers/${peerCfg.name}";
> -      value.text = peerCfg.config;
> +      value.text = ''
> +        ${peerCfg.config}
> +        ${if peerCfg.waitUntilReady then "up_sdnotify" else ""}

Fixed. Thanks for the suggestion, and sorry for the delay (was traveling).
