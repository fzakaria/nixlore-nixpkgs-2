From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap.stage0-posix: support x86_64-linux
Date: Tue, 12 Sep 2023 04:41:45 +0000
Message-ID: <232329.rc1322364414@nixpkgs.nixlore.dev>
In-Reply-To: <232329.patch.a056c7dd070e@nixpkgs.nixlore.dev>
References: <232329@nixpkgs.nixlore.dev> <232329.patch.a056c7dd070e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232329#discussion_r1322364414
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
> @@ -3,6 +3,8 @@
>  }:
>  
>  lib.makeScope newScope (self: with self; {
> +  inherit (callPackage ./platforms.nix { }) platforms stage0Arch m2libcArch m2libcOS baseAddress;
> +
>    inherit (self.callPackage ./bootstrap-sources.nix {})
>      version hex0-seed minimal-bootstrap-sources;

eval fails

```suggestion
    version hex0-seed minimal-bootstrap-sources stage0Arch;
```
