From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Mon, 04 Jul 2022 11:16:47 +0000
Message-ID: <179522.rc912900818@nixpkgs.nixlore.dev>
In-Reply-To: <179522.rc912121241@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.rc912121241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r912900818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -1,54 +1,65 @@
> [...]
> -  doCheck = false;
> +  CGO_ENABLED = 1;
>  
>    preConfigure = ''
> -    ldflags="-X github.com/abiosoft/colima/config.appVersion=${version}
> -              -X github.com/abiosoft/colima/config.revision=$(cat .git-revision)"
> +    ldflags="-s -w -X github.com/abiosoft/colima/config.appVersion=${version} \
> +    -X github.com/abiosoft/colima/config.revision=$(cat .git-revision)"

> whichever you'd prefer since you'll be maintaining it :)

well yes but that also does not mean you can do whatever.
