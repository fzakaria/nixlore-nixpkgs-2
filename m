From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: use system certificates to fix letsencrypt
Date: Thu, 28 Oct 2021 07:45:44 +0000
Message-ID: <143125.rc738106611@nixpkgs.nixlore.dev>
In-Reply-To: <143125.rc737828421@nixpkgs.nixlore.dev>
References: <143125@nixpkgs.nixlore.dev> <143125.rc737828421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143125#discussion_r738106611
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -10,6 +10,7 @@
>  , gnutls ? null
>  , libgcrypt ? null

All-packages.nix for pidging, may be relevant 
```nix
pidgin = callPackage ../applications/networking/instant-messengers/pidgin {
    openssl = if config.pidgin.openssl or true then openssl else null;
    gnutls = if config.pidgin.gnutls or false then gnutls else null;
    libgcrypt = if config.pidgin.gnutls or false then libgcrypt else null;
    startupnotification = libstartup_notification;
    plugins = [];
  };
```
