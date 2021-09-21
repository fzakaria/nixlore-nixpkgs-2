From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Tue, 21 Sep 2021 16:38:44 +0000
Message-ID: <138178.rc713226344@nixpkgs.nixlore.dev>
In-Reply-To: <138178.rc713122393@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev> <138178.rc713122393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#discussion_r713226344
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -307,6 +307,23 @@ To be able to access the web UI this port needs to be opened in the firewall.
> [...]
> +
> +  While doing this upgrade, existing applications need to be restarted, so
> +  they know how to pick up NSS modules from `/run/nss-modules`.
> +
> +  If you want to defer application restart to a later time, explicitly enable
> +  `nscd` via `services.nscd.enable` until the application restart.
> +
> +  We can mix NSS modules from any version of glibc according to

Yes. But in that case, the NSS module will just fail, and things move on to the next NSS module in nsswitch.conf - which is probably less of a bitter pill to swallow than a somewhat flaky/sometimes caching/DNS leaking nscd.
