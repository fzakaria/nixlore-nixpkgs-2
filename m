From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Explicitly require Polkit in the libvirtd module in the form of an assertion
Date: Sat, 05 Jun 2021 19:00:56 +0000
Message-ID: <94926.rc646024444@nixpkgs.nixlore.dev>
In-Reply-To: <94926.patch.45195a92ba99@nixpkgs.nixlore.dev>
References: <94926@nixpkgs.nixlore.dev> <94926.patch.45195a92ba99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94926#discussion_r646024444
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -145,6 +145,13 @@ in {
>  
>    config = mkIf cfg.enable {
>  
> +    assertions = [
> +      {
> +        assertion = config.security.polkit.enable;
> +        message = "The libvirtd module requires Polkit to be enabled ('security.polkit.enable = true').";

Would it be better if I change it like this?
```suggestion
        message = "The libvirtd module currently requires Polkit to be enabled ('security.polkit.enable = true').";
```
