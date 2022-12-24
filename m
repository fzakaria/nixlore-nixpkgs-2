From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow load libnss tcb module
Date: Sat, 24 Dec 2022 18:39:32 +0000
Message-ID: <207547.c1364570042@nixpkgs.nixlore.dev>
In-Reply-To: <207547@nixpkgs.nixlore.dev>
References: <207547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207547#issuecomment-1364570042
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not how this works. You want to add a non-glibc-provided NSS module to the lookup path.

To accomplish this, set `system.nssModules` and `system.nssDatabases` accordingly.

The nixos tooling will make sure nscd/nsncd will be appropriately restarted to be able to find the specified NSS module.

Check the following example: https://github.com/NixOS/nixpkgs/blob/4053a8dab14246f6e889732eb829a490593af80c/nixos/modules/security/google_oslogin.nix#L53

Make sure nscd / nsncd is being used, and not disabled.
