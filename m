From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jitsi-meet: updated prosody, support secure domain setup and Excalidraw whiteboards
Date: Fri, 06 Oct 2023 09:40:34 +0000
Message-ID: <227588.rc1348488036@nixpkgs.nixlore.dev>
In-Reply-To: <227588.rc1314029781@nixpkgs.nixlore.dev>
References: <227588@nixpkgs.nixlore.dev> <227588.rc1314029781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227588#discussion_r1348488036
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -293,7 +295,7 @@ in
>          enabled = true;
>          domain = cfg.hostName;
>          extraConfig = ''
> -          authentication = "jitsi-anonymous"
> +          authentication = ${if cfg.secureDomain.enable then "\"internal_hashed\"" else "\"jitsi-anonymous\""}

Hi, but I took this from their example file on GitHub: https://github.com/jitsi/jitsi-meet/blob/master/doc/debian/jitsi-meet-prosody/prosody.cfg.lua-jvb.example.
I have no idea if that makes a difference, they seem to talk about it a little in: https://wiki.archlinux.org/title/Talk:Jitsi-meet.
