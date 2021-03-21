From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] inspircd: init at 3.9.0
Date: Sun, 21 Mar 2021 11:22:25 +0000
Message-ID: <117073.rc598263230@nixpkgs.nixlore.dev>
In-Reply-To: <117073.rc598258539@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev> <117073.rc598258539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073#discussion_r598263230
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/inspircd/default.nix b/pkgs/servers/irc/inspircd/default.nix
> @@ -0,0 +1,218 @@
> [...]
> +  extras = {
> +    # GPLv2 compatible
> +    argon2 = [
> +      (libargon2 // {
> +        meta = libargon2.meta // {
> +          # use libargon2 as CC0 since ASL20 is GPLv2-incompatible
> +          # updating this here is important that meta.license is accurate
> +          license = lib.licenses.cc0;

`argon2` is available under either ASL 2.0 or CC0. Since the ASL 2.0 is incompatible with the GPL 2.0 the only terms it could be used under here is CC0.
