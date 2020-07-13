From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Mon, 13 Jul 2020 19:23:30 +0000
Message-ID: <93073.rc453878253@nixpkgs.nixlore.dev>
In-Reply-To: <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r453878253
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
> @@ -134,8 +134,7 @@ in {
>        CacheDirectoryMode = "0750";
>      };
>  
> -    environment.etc."tmpfiles.d/knot-resolver.conf".source =
> -      "${package}/lib/tmpfiles.d/knot-resolver.conf";
> +    systemd.tmpfiles.packages = package;

```suggestion
    systemd.tmpfiles.packages = [ package ];
```
