From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img: init 0.5.11
Date: Wed, 29 Sep 2021 11:32:57 +0000
Message-ID: <139655.rc718417276@nixpkgs.nixlore.dev>
In-Reply-To: <139655.patch.28262559d0fb@nixpkgs.nixlore.dev>
References: <139655@nixpkgs.nixlore.dev> <139655.patch.28262559d0fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139655#discussion_r718417276
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/img/default.nix b/pkgs/development/tools/img/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "noembed" # disables embedded `runc`
> +  ];
> +
> +  ldflags = [
> +    "-X github.com/genuinetools/img/version.VERSION=v${version}"
> +    "-s -w"
> +  ];
> +

```suggestion

  postPatch = ''  
    substituteInPlace ./internal/unshare/unshare.c \
      --replace "/usr/bin/newgidmap" "/run/wrappers/bin/newgidmap" \
      --replace "/usr/bin/newuidmap" "/run/wrappers/bin/newuidmap"
  '';
  
```
