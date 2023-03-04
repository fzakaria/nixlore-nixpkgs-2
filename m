From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isolate: init at 1.10
Date: Sat, 04 Mar 2023 12:26:59 +0000
Message-ID: <219479.rc1125458209@nixpkgs.nixlore.dev>
In-Reply-To: <219479.patch.84c3cb10083b@nixpkgs.nixlore.dev>
References: <219479@nixpkgs.nixlore.dev> <219479.patch.84c3cb10083b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219479#discussion_r1125458209
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39436,4 +39436,6 @@ with pkgs;
>    gnss-share = callPackage ../servers/gnss-share { };
>  
>    ali = callPackage ../tools/networking/ali { };
> +
> +  isolate = callPackage ../os-specific/linux/isolate { };

```suggestion
  isolate = callPackage ../tools/misc/isolate { };
```

`os-specific` is for low-level programs that are not made for other environments - things like device drivers, kernel patches...

When in doubt, just throw the things under `tools/misc/`
