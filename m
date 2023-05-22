From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apbs: init at 3.4.1
Date: Mon, 22 May 2023 19:33:11 +0000
Message-ID: <230644.rc1200957149@nixpkgs.nixlore.dev>
In-Reply-To: <230644.patch.2a2580120225@nixpkgs.nixlore.dev>
References: <230644@nixpkgs.nixlore.dev> <230644.patch.2a2580120225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230644#discussion_r1200957149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/apbs/default.nix b/pkgs/applications/science/chemistry/apbs/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-2DnHU9hMDl4OJBaTtcRiB+6R7gAeFcuOUy7aI63A3gQ=";
> +  };
> +
> +  postPatch = ''
> +    # ImportFETK.cmake downloads source and builds fetk
> +    substituteInPlace CMakeLists.txt \
> +      --replace "include(ImportFETK)" ""

```suggestion
      --replace "include(ImportFETK)" "" \
```
