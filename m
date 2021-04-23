From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd.libm: fix build
Date: Fri, 23 Apr 2021 00:11:25 +0000
Message-ID: <120255.rc618829630@nixpkgs.nixlore.dev>
In-Reply-To: <120255.patch.5c24380395af@nixpkgs.nixlore.dev>
References: <120255@nixpkgs.nixlore.dev> <120255.patch.5c24380395af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120255#discussion_r618829630
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -651,7 +651,9 @@ let
>      path = "lib/libm";
>      version = "8.0";
>      sha256 = "0i22603cgj6n00gn2m446v4kn1pk109qs1g6ylrslmihfmiy2h1d";
> +    SHLIBINSTALLDIR = "$(out)/lib";
>      meta.platforms = lib.platforms.netbsd;
> +    extraPaths = [ sys.src ];

This will need
```suggestion
    extraPaths = with self; [ sys.src ];
```
I'm afraid
