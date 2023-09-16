From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscurl: init at unstable-2023-07-10
Date: Sat, 16 Sep 2023 18:59:58 +0000
Message-ID: <243718.rc1327997779@nixpkgs.nixlore.dev>
In-Reply-To: <243718.patch.f02e363265f5@nixpkgs.nixlore.dev>
References: <243718@nixpkgs.nixlore.dev> <243718.patch.f02e363265f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243718#discussion_r1327997779
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/awscurl/default.nix b/pkgs/tools/networking/awscurl/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      homepage = "https://github.com/okigan/awscurl";
> +      license = licenses.mit;
> +      maintainers = [ maintainers.isaacshaha ];
> +      # I believe this would work on all platforms, but I don't have the
> +      # resources to verify.
> +      platforms = [
> +        "x86_64-linux"
> +      ];

I think it would be reasonable to expect, that this works on the same platforms as its dependencies, so I would say you can put `platforms = platforms.linux ++ platforms.darwin;` here.
