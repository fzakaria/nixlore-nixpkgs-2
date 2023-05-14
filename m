From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kvdo: 8.2.0.2 -> 8.2.1.6; unbreak
Date: Sun, 14 May 2023 14:50:22 +0000
Message-ID: <231813.rc1193160997@nixpkgs.nixlore.dev>
In-Reply-To: <231813.patch.86e11e5924c2@nixpkgs.nixlore.dev>
References: <231813@nixpkgs.nixlore.dev> <231813.patch.86e11e5924c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231813#discussion_r1193160997
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvdo/default.nix b/pkgs/os-specific/linux/kvdo/default.nix
> @@ -1,16 +1,19 @@
> [...]
>      owner = "dm-vdo";
>      repo = "kvdo";
>      rev = version;
> -    hash = "sha256-4FYTFUIvGjea3bh2GbQYG7hSswVDdNS3S+jWQ9+inpg=";
> +    hash = "sha256-S5r2Rgx5pWk4IsdIwmfZkuGL/oEQ3prquyVqxjR3cO0=";
>    };
>  
> +  nativeBuildInputs = [ pahole ];

```suggestion
  nativeBuildInputs = kernel.moduleBuildDependencies;
```
