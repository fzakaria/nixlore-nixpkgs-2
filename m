From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.4.2 -> 1.4.3
Date: Tue, 01 Dec 2020 17:49:34 +0000
Message-ID: <105595.rc533606213@nixpkgs.nixlore.dev>
In-Reply-To: <105595.rc533603091@nixpkgs.nixlore.dev>
References: <105595@nixpkgs.nixlore.dev> <105595.rc533603091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105595#discussion_r533606213
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
> @@ -4,15 +4,15 @@ with lib;
>  
>  buildGoPackage rec {
>    pname = "containerd";
> -  version = "1.4.2";
> +  version = "1.4.3";
>    # git commit for the above version's tag
>    commit = "7ad184331fa3e55e52b890ea95e65ba581ae3429";

This is passed into buildFlags, so yeah, this probably should've been updated. Will push a fix asap.

```
❯ ./bin/containerd -v
containerd github.com/containerd/containerd v1.4.3 7ad184331fa3e55e52b890ea95e65ba581ae3429
```

This is clearly wrong now.
