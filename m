From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Mon, 13 Jul 2020 19:23:40 +0000
Message-ID: <93073.rc453878347@nixpkgs.nixlore.dev>
In-Reply-To: <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r453878347
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/colord.nix b/nixos/modules/services/x11/colord.nix
> @@ -26,7 +26,7 @@ in {
>  
>      systemd.packages = [ pkgs.colord ];
>  
> -    environment.etc."tmpfiles.d/colord.conf".source = "${pkgs.colord}/lib/tmpfiles.d/colord.conf";
> +    systemd.tmpfiles.packages = pkgs.colord;

```suggestion
    systemd.tmpfiles.packages = [ pkgs.colord ];
```
