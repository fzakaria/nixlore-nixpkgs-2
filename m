From: "70m6" <70m6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localproxy: init at 3.1.0
Date: Wed, 26 Jul 2023 15:48:45 +0000
Message-ID: <245073.rc1275173505@nixpkgs.nixlore.dev>
In-Reply-To: <245073.rc1274979768@nixpkgs.nixlore.dev>
References: <245073@nixpkgs.nixlore.dev> <245073.rc1274979768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245073#discussion_r1275173505
X-GitHub-Login: 70m6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localproxy/default.nix b/pkgs/applications/networking/localproxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  boost = pkgs.boost181.override {enableStatic = true;};
> +in
> +  stdenv.mkDerivation (finalAttrs: {
> +    pname = "localproxy";
> +    version = "3.1.0";
> +
> +    # causes redefinition of _FORTIFY_SOURCE
> +    hardeningDisable = ["fortify3"];

I thought he just suggested spaces to go between the "'s and ['s ["fortify3"], which I did.
It's needed like in many other places of nixpkgs (git grep _FORTIFY_SOURCE), without this you would get compiler errors.
