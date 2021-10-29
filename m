From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: use system certificates to fix letsencrypt
Date: Fri, 29 Oct 2021 14:39:08 +0000
Message-ID: <143125.rc739291748@nixpkgs.nixlore.dev>
In-Reply-To: <143125.rc737828421@nixpkgs.nixlore.dev>
References: <143125@nixpkgs.nixlore.dev> <143125.rc737828421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143125#discussion_r739291748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -10,6 +10,7 @@
>  , gnutls ? null
>  , libgcrypt ? null

This top-level entry is not great. The usage of those libraries should be gated behind config with lib.optional in this file instead of overwriting the packages to null.

Like it is right now it will hide eval errors if packages are removed or renamed. and make overrides to pidgin do really unexpected things.
