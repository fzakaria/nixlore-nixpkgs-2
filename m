From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Fri, 01 Jul 2022 18:09:45 +0000
Message-ID: <179522.rc912162984@nixpkgs.nixlore.dev>
In-Reply-To: <179522.rc912121241@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.rc912121241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r912162984
X-GitHub-Login: Atemu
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

Not possible because the git revision needs to be read from a file inside the drv to know what ldflags is supposed to be set to.

This is preferrable over setting some ldflags here and some with a pure attr.
