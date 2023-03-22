From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 16:27:20 +0000
Message-ID: <222536.rc1145105186@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1144952822@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1144952822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1145105186
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1007 @@
> [...]
> +
> +        # Hardening
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        DevicePolicy = "closed";
> +        DeviceAllow = "/dev/rfkill rw";
> +        NoNewPrivileges = true;
> +        PrivateUsers = false; # hostapd requires true root access.

I'm not sure how I can test that without a special device to test it with.
