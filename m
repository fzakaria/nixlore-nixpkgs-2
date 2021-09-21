From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Tue, 21 Sep 2021 15:01:13 +0000
Message-ID: <138178.rc713132352@nixpkgs.nixlore.dev>
In-Reply-To: <138178.rc713122393@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev> <138178.rc713122393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#discussion_r713132352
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

I _think_ the above scenario being true (including guess at 4.) is what's being implied by the following comment from the linked libc-help thread:

```
i've seen dlopen of a new libnss_dns fail because it depends on
libresolv and the libc was too old to load a newer libresolv
(causing name lookup failures on a live system after a libc update).
```
