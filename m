From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin bootstrap-tools bump LLVM to 11
Date: Fri, 30 Apr 2021 02:09:34 +0000
Message-ID: <121055.rc623537900@nixpkgs.nixlore.dev>
In-Reply-To: <121055@nixpkgs.nixlore.dev>
References: <121055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121055#discussion_r623537900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/3789_70_16/default.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/3789_70_16/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    mv $out/System/* $out/
> +    rmdir $out/System
> +
> +    # TODO: do I need this?
> +    mv $out/internal_hdr/include/mach/*.h $out/include/mach
> +
> +    # Get rid of some junk lying around
> +    rm -rf $out/internal_hdr $out/usr $out/local

```suggestion
    rm -r $out/internal_hdr $out/usr $out/local
```
