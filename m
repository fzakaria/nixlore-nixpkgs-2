From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Sat, 12 Nov 2022 21:54:44 +0000
Message-ID: <199231.rc1020810603@nixpkgs.nixlore.dev>
In-Reply-To: <199231.patch.a4bdbb7073ee@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev> <199231.patch.a4bdbb7073ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#discussion_r1020810603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/go2tv/default.nix b/pkgs/applications/video/go2tv/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-linkmode=external"
> +  ];
> +
> +  subPackages = subPackage;

```suggestion
  # conditionally build with GUI or not
  subPackages = [ "cmd/${pname}" ];
```
