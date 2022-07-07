From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Thu, 07 Jul 2022 06:41:25 +0000
Message-ID: <180299.rc915512012@nixpkgs.nixlore.dev>
In-Reply-To: <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r915512012
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ DAlperin ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
> +  };
> +in
> +if stdenvNoCC.isDarwin
> +then callPackage ./darwin.nix { inherit pname version meta; }
> +else callPackage ./linux.nix { inherit pname version meta; }

What if we call this from windows or bsd? Consider asserting or at least throwing an error
