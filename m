From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Tue, 21 Sep 2021 14:51:25 +0000
Message-ID: <138178.rc713122393@nixpkgs.nixlore.dev>
In-Reply-To: <138178.patch.82c748b8f954@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev> <138178.patch.82c748b8f954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#discussion_r713122393
X-GitHub-Login: q3k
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

What happens in the following scenario?

1. Some program P is built against glibc version A
2. System gets upgraded to glibc version B that has newer version symbols, alongside with new nss modules that now link against glibc version B
3. Program P gets started (still built against glibc A, because eg. it comes from a user profile), glibc A attempts to dlopen() nss modules built against glibc B.
4. **Guess:** dlopen() fails because the nss module requests glibc symbols versioned for glibc B, but the process already has glibc A in memory.

Is this a problem known with other .so's in /run, like GL?
