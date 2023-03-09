From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-oslogin: start after network target
Date: Thu, 09 Mar 2023 08:17:47 +0000
Message-ID: <219510.rc1130630417@nixpkgs.nixlore.dev>
In-Reply-To: <219510.rc1125493990@nixpkgs.nixlore.dev>
References: <219510@nixpkgs.nixlore.dev> <219510.rc1125493990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219510#discussion_r1130630417
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/google_oslogin.nix b/nixos/modules/security/google_oslogin.nix
> @@ -50,6 +50,9 @@ in
>      systemd.packages = [ package ];
>      systemd.timers.google-oslogin-cache.wantedBy = [ "timers.target" ];
>  
> +    # Without network this will fail to fetch users which causes sudo not to work.
> +    systemd.services.google-oslogin-cache.after = [ "network.target" ];

I am aware of this target but in my experience it does not work well and is often never reached. network.target will always converge however.
