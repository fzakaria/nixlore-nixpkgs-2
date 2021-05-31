From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] CorsixTH
Date: Mon, 31 May 2021 00:46:16 +0000
Message-ID: <124286.rc642153486@nixpkgs.nixlore.dev>
In-Reply-To: <124286.patch.3d269d0fbfbf@nixpkgs.nixlore.dev>
References: <124286@nixpkgs.nixlore.dev> <124286.patch.3d269d0fbfbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286#discussion_r642153486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/corsix-th/default.nix b/pkgs/games/corsix-th/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +        owner = "CorsixTH";
> +        repo = "CorsixTH";
> +        rev = "8741d41eb5de865c633e023bcb512b779c131c5e";
> +        sha256 = "0chh9cv2kdc39sr0x8hclcyzd8dz2y6grgagqzkvr7j570wa5cqh";
> +    };
> +in
> +lib.makeScope newScope (self: with self; {
> +    corsix-th = callPackage ./corsix-th.nix { inherit baseName; inherit version; inherit githubSource; inherit audioSupport; inherit movieSupport; inherit freetypeSupport; inherit buildDocs; inherit enableUnitTests; };

```suggestion
    corsix-th = callPackage ./corsix-th.nix { inherit baseName version githubSource audioSupport; movieSupport freetypeSupport buildDocs enableUnitTests; };
```
