From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: fix dead link
Date: Sat, 23 Jan 2021 07:17:39 +0000
Message-ID: <110425.rc563031553@nixpkgs.nixlore.dev>
In-Reply-To: <110425.rc562505912@nixpkgs.nixlore.dev>
References: <110425@nixpkgs.nixlore.dev> <110425.rc562505912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110425#discussion_r563031553
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
> @@ -38,9 +38,9 @@ let
>      pname = "xrdp";
>  
>      src = fetchFromGitHub {
> -      owner = "volth";
> +      owner = "neutrinolabs";
>        repo = "xrdp";
> -      rev = "refs/tags/runtime-cfg-path-${version}";  # Fixes https://github.com/neutrinolabs/xrdp/issues/609; not a patch on top of the official repo because "xorgxrdp.configureFlags" above includes "xrdp.src" which must be patched already
> +      rev = "c2f9c44d08264e5374a0db5390dd36b9290885bd";  # Fixes https://github.com/neutrinolabs/xrdp/issues/609; not a patch on top of the official repo because "xorgxrdp.configureFlags" above includes "xrdp.src" which must be patched already

> We should probably redo the patches on a newer version.

Yes.
This is big work.
While this PR fixes a build error caused by 404.
Also it points where to find those patches which have to be redone.

> Eventually they might also be garbage collected.

Unlikely, as it is tagged in @volth repo.
We can make another fork and tag this commit too to be sure about GC
