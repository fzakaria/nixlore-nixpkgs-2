From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Fri, 07 Oct 2022 17:59:02 +0000
Message-ID: <185825.rc990373040@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc990370303@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc990370303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r990373040
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +    version = "unstable-2022-08-09";
> +    src = fetchsvn {
> +      url = "https://svn.code.sf.net/p/fteqw/code/trunk";
> +      rev = "6303";
> +      sha256 = "sha256-tSTFX59iVUvndPRdREayKpkQ+YCYKCMQe2PXZfnTgPQ=";
> +    };
> +    makeFlags = [
> +      "PKGCONFIG=pkg-config"

We export `PKG_CONFIG` as the pkg-config executable for the host platform, so it should just be `PKGCONFIG=$(PKG_CONFIG)`.
