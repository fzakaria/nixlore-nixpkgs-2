From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jitsi-meet: updated prosody, support secure domain setup and Excalidraw whiteboards
Date: Sat, 02 Sep 2023 23:28:50 +0000
Message-ID: <227588.rc1314029781@nixpkgs.nixlore.dev>
In-Reply-To: <227588.patch.1f438f858fea@nixpkgs.nixlore.dev>
References: <227588@nixpkgs.nixlore.dev> <227588.patch.1f438f858fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227588#discussion_r1314029781
X-GitHub-Login: SomeoneSerge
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

https://jitsi.github.io/handbook/docs/devops-guide/secure-domain/ refers to `"anonymous"` rather than `"jitsi-anonymous"`?
