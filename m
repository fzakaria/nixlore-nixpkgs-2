From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: detect unicode properly
Date: Tue, 02 Aug 2022 12:10:53 +0000
Message-ID: <183904.rc935502120@nixpkgs.nixlore.dev>
In-Reply-To: <183904.patch.4d6a9a0ba12c@nixpkgs.nixlore.dev>
References: <183904@nixpkgs.nixlore.dev> <183904.patch.4d6a9a0ba12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183904#discussion_r935502120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -130,7 +138,7 @@ in
>      })
>  
>      (mkIf setVconsole (mkMerge [
> -      { environment.systemPackages = [ pkgs.kbd ];
> +      { environment.systemPackages = [ pkgs.kbd pkgs.locale ];

```suggestion
      { environment.systemPackages = with pkgs; [ kbd locale ];
```
