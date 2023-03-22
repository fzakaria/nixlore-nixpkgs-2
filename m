From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 14:58:12 +0000
Message-ID: <222536.rc1144952822@nixpkgs.nixlore.dev>
In-Reply-To: <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1144952822
X-GitHub-Login: mweinelt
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

It requires capabilities in the host namespace, that is different from actually requiring root access.

I do wonder whether `DynamicUser` with `AmbientCapabilities` could do the job as well. Likely depends on the number of weird driver interfaces we enable. Probably fine for nl80211 though.
