From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Tue, 01 Dec 2020 09:45:52 +0000
Message-ID: <101071.rc533240124@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r533240124
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -249,8 +274,32 @@ let
> [...]
> +        "r $path/share/**"
> +        # Note that not all libraries are prefixed with "lib",
> +        # eg. glibc-2.30/lib/ld-2.30.so
> +        "mr $path/lib/**.so*"
> +        # eg. glibc-2.30/lib/gconv/gconv-modules
> +        "r $path/lib/**"
> +      ]
> +    }: rootPaths: runCommand "apparmor-closure-rules" {} ''

I think these should be named by argument, for clarity in the store
