From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-oslogin: start after network target
Date: Sat, 04 Mar 2023 15:52:02 +0000
Message-ID: <219510.rc1125494356@nixpkgs.nixlore.dev>
In-Reply-To: <219510.patch.e911e0cd95b5@nixpkgs.nixlore.dev>
References: <219510@nixpkgs.nixlore.dev> <219510.patch.e911e0cd95b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219510#discussion_r1125494356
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

How does this fail? Is it crashing (without being automatically restarted) because the network stack isn't up, or does it actively need an active network connection?

https://systemd.io/NETWORK_ONLINE/ says for `network.target`:

> network.target indicates that the network management stack has been started. *Ordering after it it has little meaning during start-up: whether any network interfaces are already configured when it is reached is not defined*.

Are you sure this fixes the issue in all cases?
