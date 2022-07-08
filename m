From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Fri, 08 Jul 2022 01:05:24 +0000
Message-ID: <180299.rc916380798@nixpkgs.nixlore.dev>
In-Reply-To: <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r916380798
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    maintainers = with maintainers; [ DAlperin jk ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
> +  };
> +in
> +assert lib.assertMsg (stdenvNoCC.isDarwin || stdenvNoCC.isLinux) "Only supported on darwin and linux";
> +if stdenvNoCC.isDarwin
> +then callPackage ./darwin.nix { inherit pname version meta; }
> +else callPackage ./linux.nix { inherit pname version meta; }

Why such an ugliness? The expressions are too similar to be treated in separate files.
