From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendor-reset: init at unstable-2021-02-16
Date: Fri, 19 Mar 2021 22:04:18 +0000
Message-ID: <103816.rc597997436@nixpkgs.nixlore.dev>
In-Reply-To: <103816.patch.0968946551ab@nixpkgs.nixlore.dev>
References: <103816@nixpkgs.nixlore.dev> <103816.patch.0968946551ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103816#discussion_r597997436
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19639,6 +19639,8 @@ in
>  
>      v86d = callPackage ../os-specific/linux/v86d { };
>  
> +    vendor-reset = if lib.versionAtLeast kernel.version "4.19" then callPackage ../os-specific/linux/vendor-reset { } else null;

```suggestion
    vendor-reset = callPackage ../os-specific/linux/vendor-reset { };
```
