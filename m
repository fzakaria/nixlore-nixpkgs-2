From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: put packages in a different scope
Date: Sun, 16 Jul 2023 00:05:16 +0000
Message-ID: <243679.rc1264586187@nixpkgs.nixlore.dev>
In-Reply-To: <243679.rc1264583080@nixpkgs.nixlore.dev>
References: <243679@nixpkgs.nixlore.dev> <243679.rc1264583080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243679#discussion_r1264586187
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/pidgin-packages.nix b/pkgs/top-level/pidgin-packages.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +lib.makeScope newScope (self:
> +  let callPackage = self.callPackage;
> +  in {
> +    pidgin = callPackage ../applications/networking/instant-messengers/pidgin {
> +      withOpenssl = config.pidgin.openssl or true;
> +      withGnutls = config.pidgin.gnutls or false;
> +      plugins = [];

passed as a scope element like how it is in lua instead of passing as callPackage argument
