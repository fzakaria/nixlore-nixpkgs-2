From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-oslogin: start after network target
Date: Thu, 09 Mar 2023 09:18:59 +0000
Message-ID: <219510.rc1130700091@nixpkgs.nixlore.dev>
In-Reply-To: <219510.rc1125494356@nixpkgs.nixlore.dev>
References: <219510@nixpkgs.nixlore.dev> <219510.rc1125494356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219510#discussion_r1130700091
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/google_oslogin.nix b/nixos/modules/security/google_oslogin.nix
> @@ -50,6 +50,9 @@ in
>      systemd.packages = [ package ];
>      systemd.timers.google-oslogin-cache.wantedBy = [ "timers.target" ];
>  
> +    # Without network this will fail to fetch users which causes sudo not to work.

Someone else will stumble over that and ask themselves why this should fix anything, and we don't have a comment "well, this fixes it mostly and `network-online.target` might be the better choice, and if it's not reached due to other buggy network stacks, that's another problem that should be fixed on the source.
